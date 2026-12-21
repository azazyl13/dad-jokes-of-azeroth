# Dad Jokes of Azeroth

**Terrible, lore-rooted jokes for the campfires and taverns of World of Warcraft: Forever.**

DJA lets players share a random joke with nearby players using local `/say`, or preview jokes privately in their own chat window.

> **Status: early development / alpha.** The addon has been installed and tested in the WoW: Forever client. Public `/say` delivery and private preview are confirmed in-game. Faction and zone detection were added in 0.3.0-alpha. Race and class detection were added in 0.3.1-alpha. All four require live-client verification.

## Current target

- Game: World of Warcraft: Forever
- Client family: Camelot / Forever
- Interface version: `16001`

## Commands

- `/joke` — tell a random joke in local `/say`.
- `/joke preview` — display a joke only in your own chat window.
- `/joke status` — show the faction, race, class, and zone detected by the addon.
- `/joke help` — show command help.
- `/dja` or `/dadjoke` — alternate command aliases.

Jokes are selected through a weighted shuffle bag. Zone-specific jokes and jokes aimed at the opposing faction are favored, while every entry remains available during a complete bag cycle.

## 0.3.1-alpha features

- Lore-tagged joke entries with editorial notes, categories, faction targets, zone tags, and timeline labels.
- Faction-aware weighting: Alliance characters favor Horde-targeted jokes; Horde characters favor Alliance-targeted jokes.
- Zone-aware weighting for selected zones, with general jokes as a fallback.
- Player race and class detection, currently reported by `/joke status` for compatibility testing.
- `/joke status` for checking detected faction, race, class, and zone.
- A small **The Unthinkable Future** collection framed as rumors and unlikely prophecies, not events that have already happened.

**Compatibility note:** The faction, race, class, and zone functions are checked at runtime. If the Forever client does not expose them, the addon falls back to general joke selection and reports the missing value in `/joke status`. Actual behavior must be confirmed in the Forever client.

**Chat safety:** Public chat is sent only in direct response to a player-entered slash command, never from a timer or background event. Public chat may also be blocked during encounters or other communication-restricted activities.

The `/joke` command is also a built-in emote command in WoW. This addon intentionally registers that command for its joke-sharing feature while loaded.

## Install for testing

1. Download or clone this repository.
2. Copy the `DadJokesOfAzeroth` folder into your WoW: Forever installation's `_forever_\\Interface\\AddOns\\` directory.
3. Confirm the folder contains `DadJokesOfAzeroth_Forever.toc`, `Core.lua`, and `Jokes.lua`.
4. Launch the game and enable **Dad Jokes of Azeroth** in the AddOns list.
5. Enter the world and type `/joke status`, then `/joke preview`.

## Project layout

```
DadJokesOfAzeroth/
├── DadJokesOfAzeroth_Forever.toc
├── Core.lua
└── Jokes.lua
```

## Development

This is an independent community project and is not affiliated with or endorsed by Blizzard Entertainment or the WoW: Forever team.

Bug reports, compatibility notes, and joke contributions are welcome through GitHub Issues and Pull Requests. Please keep submitted jokes suitable for general in-game chat and grounded in the Forever-era world.

## Roadmap

- [x] Initial Forever addon scaffold
- [x] Public `/say` delivery confirmed in the live client
- [x] Private joke preview confirmed in the live client
- [x] Lore metadata and initial Azeroth-focused joke collection
- [x] Faction-aware and zone-aware weighted selection implemented
- [ ] Verify faction detection in the live Forever client
- [ ] Verify race detection in the live Forever client
- [ ] Verify class detection in the live Forever client
- [ ] Verify zone detection in the live Forever client
- [ ] Review joke quality and expand lore coverage
- [ ] Verify full shuffle-bag cycle in-game
- [ ] Prepare a tagged release and CurseForge project page

See [CHANGELOG.md](CHANGELOG.md) for development notes.
