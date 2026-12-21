# Dad Jokes of Azeroth

**A World of Warcraft: Forever addon bringing terrible dad jokes to the campfires of Azeroth.**

Dad Jokes of Azeroth (DJA) lets players share a randomly selected joke with nearby players using the `/say` channel.

> **Status: early development / alpha.** This is the first project scaffold. It has not yet been tested in the live WoW: Forever client.

## Current target

- Game: World of Warcraft: Forever
- Client family: Camelot / Forever
- Interface version: `16001`
- Addon TOC: `DadJokesOfAzeroth_Forever.toc`

## Commands

- `/joke` — tell a random joke in local `/say`.
- `/dja` or `/dadjoke` — alternate commands.
- `/dja help` — show command help.

**Important:** WoW: Forever protects public chat actions. The addon sends only in direct response to a player-entered slash command, never from a timer or background event. Public chat may also be blocked during encounters or other communication-restricted activities. We need to verify the exact behavior in-game during alpha testing.

The `/joke` command is also a built-in emote command in WoW. This addon intentionally registers that command for its joke-sharing feature while loaded.

## Install for testing

1. Download or clone this repository.
2. Copy the `DadJokesOfAzeroth` folder into your WoW: Forever installation's `_forever_\\Interface\\AddOns\\` directory.
3. Confirm the folder contains `DadJokesOfAzeroth_Forever.toc`, `Core.lua`, and `Jokes.lua`.
4. Launch the game and enable **Dad Jokes of Azeroth** in the AddOns list.
5. Enter the world and type `/joke`.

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
- [ ] Verify slash-command registration and public chat behavior in the live client
- [ ] Expand and review the joke library
- [ ] Add settings and contribution guidance
- [ ] Prepare a tagged release and CurseForge project page

See [CHANGELOG.md](CHANGELOG.md) for development notes.
