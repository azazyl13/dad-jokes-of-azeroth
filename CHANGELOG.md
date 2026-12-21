# Changelog

All notable changes to Dad Jokes of Azeroth will be documented here.

## [0.1.0-alpha] - 2026-12-21

### Added
- Initial World of Warcraft: Forever addon scaffold.
- Forever TOC targeting interface 16001.
- `/joke`, `/dja`, and `/dadjoke` commands.
- Initial joke collection.
- Shuffle-bag selection to avoid repeats until the collection cycles.
- Chat-lockdown check and a short send cooldown.

### Testing needed
- Confirm addon loads in the current WoW: Forever client.
- Confirm the addon successfully claims `/joke` over the built-in emote command.
- Confirm a player-entered slash command is accepted as the required hardware event for `SAY`.
