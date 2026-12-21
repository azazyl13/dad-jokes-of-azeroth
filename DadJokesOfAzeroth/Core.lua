local ADDON_NAME, DJA = ...

DJA = DJA or {}

local PREFIX = "|cffd7a64aDad Jokes of Azeroth|r"
local jokeBag = {}
local cycleUsed = {}
local bagContext = nil
local lastJokeId = nil
local lastSentAt = 0
local SEND_COOLDOWN = 2

local function Print(message)
    DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. ": " .. message)
end

local function GetPlayerFaction()
    if type(UnitFactionGroup) == "function" then
        local ok, faction = pcall(UnitFactionGroup, "player")
        if ok and (faction == "Alliance" or faction == "Horde") then
            return faction
        end
    end
    return nil
end

local function GetPlayerZone()
    local zone = nil

    if type(GetRealZoneText) == "function" then
        local ok, value = pcall(GetRealZoneText)
        if ok and type(value) == "string" and value ~= "" then
            zone = value
        end
    end

    if not zone and type(GetZoneText) == "function" then
        local ok, value = pcall(GetZoneText)
        if ok and type(value) == "string" and value ~= "" then
            zone = value
        end
    end

    return zone
end

-- UnitRace and UnitClass return localized and English names on the
-- classic-era API. Prefer English names for stable metadata matching.
local function GetPlayerRace()
    if type(UnitRace) ~= "function" then
        return nil
    end

    local ok, localizedName, englishName = pcall(UnitRace, "player")
    if ok then
        return englishName or localizedName
    end
    return nil
end

local function GetPlayerClass()
    if type(UnitClass) ~= "function" then
        return nil
    end

    local ok, localizedName, englishName = pcall(UnitClass, "player")
    if ok then
        return englishName or localizedName
    end
    return nil
end

local function ContainsValue(values, target)
    if type(values) ~= "table" then
        return false
    end
    for index = 1, #values do
        if values[index] == target then
            return true
        end
    end
    return false
end

local function GetJokeWeight(joke, faction, race, class, zone)
    local weight = 1

    if joke.zone and zone and joke.zone == zone then
        weight = weight + 10
    end

    if joke.targetFaction then
        if (faction == "Alliance" and joke.targetFaction == "Horde")
            or (faction == "Horde" and joke.targetFaction == "Alliance") then
            weight = weight + 5
        elseif faction and joke.targetFaction == faction then
            weight = weight + 0.25
        end
    else
        weight = weight + 2
    end

    if joke.targetRace and race and joke.targetRace == race then
        weight = weight + 4
    elseif ContainsValue(joke.targetRaces, race) then
        weight = weight + 4
    end

    if joke.targetClass and class and joke.targetClass == class then
        weight = weight + 4
    elseif ContainsValue(joke.targetClasses, class) then
        weight = weight + 4
    end

    return weight
end

local function GetContext()
    local faction = GetPlayerFaction()
    local race = GetPlayerRace()
    local class = GetPlayerClass()
    local zone = GetPlayerZone()
    local signature = table.concat({
        faction or "",
        race or "",
        class or "",
        zone or "",
    }, "|")
    return faction, race, class, zone, signature
end

local function BuildJokeBag(excluded)
    local jokes = DJA.Jokes or {}
    local faction, race, class, zone, signature = GetContext()
    local candidates = {}
    local totalWeight = 0

    for index = 1, #jokes do
        if not excluded or not excluded[index] then
            local joke = jokes[index]
            local weight = GetJokeWeight(joke, faction, race, class, zone)
            totalWeight = totalWeight + weight
            candidates[#candidates + 1] = { index = index, weight = weight }
        end
    end

    jokeBag = {}

    -- Weighted sampling without replacement: every eligible joke appears once
    -- in the cycle, with context-relevant entries shuffled toward the front.
    while #candidates > 0 do
        local roll = math.random() * totalWeight
        local chosen = #candidates
        for position = 1, #candidates do
            roll = roll - candidates[position].weight
            if roll <= 0 then
                chosen = position
                break
            end
        end
        local selected = table.remove(candidates, chosen)
        jokeBag[#jokeBag + 1] = selected.index
        totalWeight = totalWeight - selected.weight
    end

    if #jokeBag > 1 and jokeBag[1] == lastJokeId then
        jokeBag[1], jokeBag[2] = jokeBag[2], jokeBag[1]
    end
    bagContext = signature
end

local function GetNextJoke()
    local jokes = DJA.Jokes or {}
    if #jokes == 0 then
        return nil
    end

    local _, _, _, _, currentContext = GetContext()
    if bagContext ~= currentContext then
        BuildJokeBag(cycleUsed)
    end

    if #jokeBag == 0 then
        cycleUsed = {}
        BuildJokeBag()
    end

    local index = table.remove(jokeBag, 1)
    if not index then
        return nil
    end

    cycleUsed[index] = true
    lastJokeId = index
    return jokes[index]
end

-- Synthetic selection-test pool. These are labels, not real jokes.
local testPool = nil
local testBag = {}
local testCycleUsed = {}
local testBagContext = nil
local testLastId = nil

local function AddTestEntries(pool, count, metadata, label)
    for index = 1, count do
        local entry = {}
        for key, value in pairs(metadata) do
            entry[key] = value
        end
        entry.testLabel = label
        pool[#pool + 1] = entry
    end
end

local function BuildTestPool()
    local pool = {}
    local factionCategories = { "political", "regional", "military", "cultural" }
    local races = { "Human", "Dwarf", "Night Elf", "Gnome", "Orc", "Undead", "Tauren", "Troll" }
    local classes = { "Warrior", "Paladin", "Hunter", "Rogue", "Priest", "Shaman", "Mage", "Warlock", "Druid" }
    local zones = { "Westfall", "Wetlands", "Elwynn Forest", "Dun Morogh", "Tirisfal Glades", "Stranglethorn Vale", "The Barrens" }
    local genericCategories = { "wildlife", "tradeskill", "profession", "adventurer", "tavern", "travel" }

    for _, faction in ipairs({ "Alliance", "Horde" }) do
        for _, category in ipairs(factionCategories) do
            AddTestEntries(pool, 25, { targetFaction = faction, category = category },
                "pokes at " .. faction .. " | " .. category)
        end
    end
    for _, race in ipairs(races) do
        AddTestEntries(pool, 20, { targetRace = race, category = "race" },
            race .. "-targeted race joke")
    end
    for _, class in ipairs(classes) do
        AddTestEntries(pool, 20, { targetClass = class, category = "class" },
            class .. "-targeted class joke")
    end
    for _, zone in ipairs(zones) do
        AddTestEntries(pool, 20, { zone = zone, category = "regional" },
            zone .. " regional joke")
    end
    for _, category in ipairs(genericCategories) do
        AddTestEntries(pool, 20, { category = category },
            "generic " .. category .. " joke")
    end
    return pool
end

local function BuildTestBag(excluded)
    local faction, race, class, zone, signature = GetContext()
    local candidates = {}
    local totalWeight = 0
    for index = 1, #testPool do
        if not excluded or not excluded[index] then
            local weight = GetJokeWeight(testPool[index], faction, race, class, zone)
            totalWeight = totalWeight + weight
            candidates[#candidates + 1] = { index = index, weight = weight }
        end
    end
    testBag = {}
    while #candidates > 0 do
        local roll = math.random() * totalWeight
        local chosen = #candidates
        for position = 1, #candidates do
            roll = roll - candidates[position].weight
            if roll <= 0 then
                chosen = position
                break
            end
        end
        local selected = table.remove(candidates, chosen)
        testBag[#testBag + 1] = selected.index
        totalWeight = totalWeight - selected.weight
    end
    if #testBag > 1 and testBag[1] == testLastId then
        testBag[1], testBag[2] = testBag[2], testBag[1]
    end
    testBagContext = signature
end

local function PreviewSelectionTest(reset)
    if not testPool then
        testPool = BuildTestPool()
    end
    if reset then
        testBag = {}
        testCycleUsed = {}
        testBagContext = nil
        testLastId = nil
        Print("Synthetic selection test reset. The next preview starts a fresh sample.")
        return
    end
    local _, _, _, _, currentContext = GetContext()
    if testBagContext ~= currentContext then
        BuildTestBag(testCycleUsed)
    end
    if #testBag == 0 then
        testCycleUsed = {}
        BuildTestBag()
    end
    local index = table.remove(testBag, 1)
    if not index then
        Print("Synthetic selection pool is empty.")
        return
    end
    testCycleUsed[index] = true
    testLastId = index
    DEFAULT_CHAT_FRAME:AddMessage("|cffffcc00[DJA FILTER TEST]|r " .. testPool[index].testLabel)
end

local function GetJokeText(joke)
    if type(joke) == "table" then
        return joke.text
    end
    return joke
end

local function PreviewJoke()
    local joke = GetNextJoke()
    local text = joke and GetJokeText(joke)

    if not text then
        Print("The joke book is empty. Something has gone terribly pun-ful.")
        return
    end

    DEFAULT_CHAT_FRAME:AddMessage("|cff69ccf0[DJA Preview]|r " .. text)
end

local function TellJoke()
    local chatInfo = C_ChatInfo

    if not chatInfo or not chatInfo.SendChatMessage then
        Print("This client does not expose the expected chat API. Please report your client build.")
        return
    end

    if chatInfo.InChatMessagingLockdown and chatInfo.InChatMessagingLockdown() then
        Print("Chat is restricted right now. Try again when the encounter or restricted activity is over.")
        return
    end

    local now = GetTime()
    if now - lastSentAt < SEND_COOLDOWN then
        Print("Give the audience a moment to recover before the next joke.")
        return
    end

    local joke = GetNextJoke()
    local text = joke and GetJokeText(joke)

    if not text then
        Print("The joke book is empty. Something has gone terribly pun-ful.")
        return
    end

    -- Public chat is sent only in direct response to the player's slash command.
    chatInfo.SendChatMessage(text, "SAY")
    lastSentAt = now
end

local function ShowStatus()
    local faction = GetPlayerFaction() or "unavailable"
    local race = GetPlayerRace() or "unavailable"
    local class = GetPlayerClass() or "unavailable"
    local zone = GetPlayerZone() or "unavailable"
    Print("Detected faction: " .. faction .. " | Race: " .. race .. " | Class: " .. class)
    Print("Detected zone: " .. zone)
    Print("Joke collection: " .. tostring(#(DJA.Jokes or {})) .. " lore-tagged entries.")
end

local function ShowHelp()
    Print("Type /joke to share a random joke with nearby players.")
    Print("Type /joke preview to see a joke privately.")
    Print("Type /joke status to check detected faction, race, class, and zone.")
    Print("Type /joke test for a synthetic filter label; /joke test reset starts a fresh sample.")
    Print("Alternates: /dja or /dadjoke. Type /dja help for help.")
end

local function HandleCommand(message)
    local argument = (message or ""):lower():match("^%s*(.-)%s*$")

    if argument == "help" then
        ShowHelp()
    elseif argument == "preview" then
        PreviewJoke()
    elseif argument == "status" then
        ShowStatus()
    elseif argument == "test" then
        PreviewSelectionTest(false)
    elseif argument == "test reset" then
        PreviewSelectionTest(true)
    elseif argument == "" then
        TellJoke()
    else
        ShowHelp()
    end
end

SLASH_joke1 = "/joke"
SlashCmdList["joke"] = HandleCommand

SLASH_DADJOKES1 = "/dja"
SLASH_DADJOKES2 = "/dadjoke"
SlashCmdList["DADJOKES"] = HandleCommand

Print("loaded. Type /joke, /joke preview, or /joke status.");
