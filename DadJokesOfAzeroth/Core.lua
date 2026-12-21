local ADDON_NAME, DJA = ...

DJA = DJA or {}

local PREFIX = "|cffd7a64aDad Jokes of Azeroth|r"
local jokeBag = {}
local lastJokeIndex = nil
local lastSentAt = 0
local SEND_COOLDOWN = 2

local function Print(message)
    DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. ": " .. message)
end

local function ShuffleJokeBag()
    local jokes = DJA.Jokes or {}
    jokeBag = {}

    for index = 1, #jokes do
        jokeBag[index] = index
    end

    -- Fisher-Yates shuffle.
    for index = #jokeBag, 2, -1 do
        local swapIndex = math.random(index)
        jokeBag[index], jokeBag[swapIndex] = jokeBag[swapIndex], jokeBag[index]
    end

    -- Avoid repeating the last joke when a fresh bag is created.
    if #jokeBag > 1 and jokeBag[1] == lastJokeIndex then
        jokeBag[1], jokeBag[2] = jokeBag[2], jokeBag[1]
    end
end

local function GetNextJoke()
    local jokes = DJA.Jokes or {}

    if #jokes == 0 then
        return nil
    end

    if #jokeBag == 0 then
        ShuffleJokeBag()
    end

    local index = table.remove(jokeBag, 1)
    lastJokeIndex = index

    return jokes[index]
end

local function PreviewJoke()
    local joke = GetNextJoke()
    if not joke then
        Print("The joke book is empty. Something has gone terribly pun-ful.")
        return
    end

    -- AddMessage writes directly to this player's chat frame. It does not
    -- send a chat event or broadcast anything to other players.
    DEFAULT_CHAT_FRAME:AddMessage("|cff69ccf0[DJA Preview]|r " .. joke)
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
    if not joke then
        Print("The joke book is empty. Something has gone terribly pun-ful.")
        return
    end

    -- This is called only from the player's explicit slash-command action.
    -- Forever requires a hardware event for SAY; live-client testing will
    -- confirm whether this slash-command path satisfies that requirement.
    chatInfo.SendChatMessage(joke, "SAY")
    lastSentAt = now
end

local function ShowHelp()
    Print("Type /joke to share a random joke with nearby players.")
    Print("Type /joke preview to see a joke privately in your chat window.")
    Print("Alternates: /dja or /dadjoke. Type /dja help to see this message.")
end

local function HandleCommand(message)
    local argument = (message or ""):lower():match("^%s*(.-)%s*$")

    if argument == "help" then
        ShowHelp()
    elseif argument == "preview" then
        PreviewJoke()
    elseif argument == "" then
        TellJoke()
    else
        ShowHelp()
    end
end

-- /joke is a built-in emote command. We intentionally replace its handler
-- while this addon is loaded, following the standard WoW slash-command API.
SLASH_joke1 = "/joke"
SlashCmdList["joke"] = HandleCommand

-- Addon-specific aliases remain available if another addon claims /joke.
SLASH_DADJOKES1 = "/dja"
SLASH_DADJOKES2 = "/dadjoke"
SlashCmdList["DADJOKES"] = HandleCommand

Print("loaded. Type /joke to share a terrible joke, or /joke preview to preview one privately!");
