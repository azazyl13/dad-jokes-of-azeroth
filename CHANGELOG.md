# Changelog

All notable changes to Dad Jokes of Azeroth will be documented here.

## [0.4.1-alpha] - 2026-12-21

### Added
- Added a private synthetic selection test with a large pool of labeled entries.
- `/joke test` previews one synthetic label using the same faction, race, class, and zone weighting as real jokes.
- `/joke test reset` starts a fresh synthetic sample.
- The pool contains faction-targeted, race-targeted, class-targeted, zone-specific, and generic entries.
- Test previews do not consume or alter the real joke shuffle bag and never send public chat.

### Testing
- Repeated `/joke test` previews make selection tendencies easier to observe.
- Weighting and context changes still require live observation.

## [0.4.0-alpha] - 2026-12-21

### Added
- Added race-aware and class-aware joke metadata and weighting.
- Race and class jokes receive a relevance boost for matching characters.
- Added context-sensitive bag rebuilding when faction, race, class, or zone changes.
- Context changes reshuffle only jokes not yet seen in the current full collection cycle.

### Preserved
- Zone and opposing-faction preferences.
- Weighted shuffle-bag selection without repeats during a complete cycle.
- Every joke remains eligible, including general jokes.
- Public chat is sent only in direct response to the player's slash command.

### Testing
- Race, class, faction, and zone detection are confirmed in the live WoW: Forever client.
- New selection weighting and context-change behavior require live testing.

## [0.3.1-alpha] - 2026-12-21

### Added
- Added runtime detection for the player's race and class using the classic-era `UnitRace` and `UnitClass` APIs.
- Expanded `/joke status` to report faction, race, class, and current zone.
- Detection calls fail safely and report `unavailable` if the client does not expose the expected API.

### Compatibility
- Race and class detection are implemented but still require live verification in the WoW: Forever client.

## [0.3.0-alpha] - 2026-12-21

### Added
- Replaced the generic joke list with an initial Azeroth-focused collection.
- Added editorial metadata for category, lore rationale, faction target, zone, and timeline status.
- Added faction-aware joke weighting.
- Added zone-aware joke weighting for selected zones, with general jokes as fallback.
- Added `/joke status` to display the detected faction and zone.
- Added **The Unthinkable Future** jokes, framed as rumors and implausible prophecies.

### Compatibility
- Faction and zone API calls are checked at runtime and fail safely when unavailable.
- Live-client verification of faction and zone detection is still required.

### Preserved
- `/joke`, `/joke preview`, `/joke help`, and aliases.
- Public chat only occurs in response to the player's explicit slash command.
- Shuffle-bag selection without repeats during a complete cycle.

## [0.2.0-alpha] - 2026-12-21

### Added
- `/joke preview` displays the next joke locally in the player's chat frame without broadcasting it.
- `/joke help` lists the available commands.
- Preview output has a distinct color label.

### Confirmed in WoW: Forever
- Addon appears in the AddOns list, is enabled, and is not marked out of date.
- `/joke` successfully selects and broadcasts jokes through local `/say`.
- Private preview works in-game and does not broadcast.

## [0.1.0-alpha] - 2026-12-21

### Added
- Initial World of Warcraft: Forever addon scaffold.
- Forever TOC targeting interface 16001.
- `/joke`, `/dja`, and `/dadjoke` commands.
- Initial joke collection.
- Shuffle-bag selection to avoid repeats until the collection cycles.
- Chat-lockdown check and a short send cooldown.
