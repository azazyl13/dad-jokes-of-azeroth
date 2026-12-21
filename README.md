# Dad Jokes of Azeroth

**A World of Warcraft: Forever addon bringing terrible dad jokes to the campfires of Azeroth.**

Dad Jokes of Azeroth (DJA) lets players share a randomly selected joke with nearby players using the `/say` channel, or preview jokes privately in their own chat window.

> **Status: early development / alpha.** The addon has been installed and tested in the WoW: Forever client. Public `/say` delivery is confirmed. Private preview was added in 0.2.0-alpha and still needs an in-game test.

## Current target

- Game: World of Warcraft: Forever
- Client family: Camelot / Forever
- Interface version: `16001`
- Addon TOC: `DadJokesOfAzeroth_Forever.toc`

## Commands

- `/joke` — tell a random joke in local `/say`.
- `/joke preview` — display a joke only in your own chat window. This does not send a chat message.
- `/joke help` — show command help.
- `/dja` or `/dadjoke` — alternate command aliases; these also accept `preview` and `help`.

Jokes are selected from a shuffle bag to avoid repeats until the collection cycles. A private preview also advances the same joke sequence.

**Important:** WoW: Forever protects public chat actions. The addon sends only in direct response to a player-entered slash command, never from a timer or background event. Public chat may also be blocked during encounters or other communication-restricted activities.

The `/joke` command is also a built-in emote command in WoW. This addon intentionally registers that command for its joke-sharing feature while loaded.

## Install for testing

1. Download or clone this repository.
2. Copy the `DadJokesOfAzeroth` folder into your WoW: Forever installation's `_forever_\\Interface\\AddOns\\` directory.
3. Confirm the folder contains `DadJokesOfAzeroth_Forever.toc`, `Core.lua`, and `Jokes.lua`.
4. Launch the game and enable **Dad Jokes of Azeroth** in the AddOns list.
5. Enter the world and type `/joke preview` to test privately, or `/joke` to share publicly.

If the addon is listed as out of date or does not load, tell us the exact client build shown by the launcher and any error message.

## Project layout

```
DadJokesOfAzeroth/
├── DadJokesOfAzeroth_Forever.toc
├── Core.lua
└── Jokes.lua
```

## Development

This is an independent community project and is not affiliated with or endorsed by Blizzard Entertainment or the WoW: Forever team.

Bug reports, compatibility notes, and joke contributions are welcome through GitHub Issues and Pull Requests. Please keep submitted jokes suitable for general in-game chat.

## Roadmap

- [x] Initial Forever addon scaffold
- [x] Random joke selection with a shuffle bag (no repeats until the collection cycles)
- [x] Confirm addon loads and public `/say` delivery works in the live client
- [x] Add private joke preview command
- [ ] Verify private preview output in the live client
- [ ] Expand and review the joke library
- [ ] Add settings and contribution guidance
- [ ] Prepare a tagged release and CurseForge project page

See [CHANGELOG.md](CHANGELOG.md) for development notes.
