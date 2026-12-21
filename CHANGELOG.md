# Changelog

All notable changes to Dad Jokes of Azeroth will be documented here.

## [0.2.0-alpha] - 2026-12-21

### Added
- `/joke preview` displays the next joke locally in the player's chat frame without broadcasting it.
- `/joke help` lists the available commands.
- Preview output has a distinct color label.

### Confirmed in WoW: Forever
- Addon appears in the AddOns list, is enabled, and is not marked out of date.
- `/joke` successfully selects and broadcasts jokes through local `/say`.

### Still to test
- Confirm private preview output in-game.
- Confirm shuffle-bag repeat prevention across a full collection cycle.
- Confirm exact behavior across reloads and restricted chat situations.

## [0.1.0-alpha] - 2026-12-21

### Added
- Initial World of Warcraft: Forever addon scaffold.
- Forever TOC targeting interface 16001.
- `/joke`, `/dja`, and `/dadjoke` commands.
- Initial joke collection.
- Shuffle-bag selection to avoid repeats until the collection cycles.
- Chat-lockdown check and a short send cooldown.
