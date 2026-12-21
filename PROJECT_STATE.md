# Dad Jokes of Azeroth (DJA) — Project Handoff

Last verified: 2026-12-21  
Repository: https://github.com/azazyl13/dad-jokes-of-azeroth  
Default branch: `main`  
Current version: `0.4.1-alpha`

## Purpose

Dad Jokes of Azeroth is a World of Warcraft: Forever addon for sharing terrible, lore-rooted jokes through local `/say`, with private previews and context-aware joke selection.

## Current technical baseline

- Target: WoW: Forever, Camelot / Forever client family.
- Interface version: `16001`.
- Addon files: `DadJokesOfAzeroth/DadJokesOfAzeroth_Forever.toc`, `Core.lua`, and `Jokes.lua`.
- Commands: `/joke`, `/joke preview`, `/joke status`, `/joke help`, `/joke test`, `/joke test reset`; aliases `/dja` and `/dadjoke`.
- Public joke delivery and private preview have been confirmed in the live game client.
- Faction, race, class, and zone detection have been confirmed in the live client.
- The selector uses a weighted shuffle bag. Zone-specific, opposing-faction, matching-race, and matching-class entries receive relevance weighting. All entries remain eligible during a complete bag cycle.
- When faction, race, class, or zone changes, the bag is rebuilt using jokes not yet seen in the current cycle.
- Public chat is only sent in direct response to a player-entered slash command, never by timers or background events. Communication-restricted encounters may block public delivery.
- The private synthetic `/joke test` pool exercises the same weighting dimensions without consuming the real joke bag or sending public chat.

## Exact stopping point

Version `0.4.1-alpha` is installed and the synthetic `/joke test` selection pool has been exercised in-game across multiple screenshot batches. The labels observed in those tests confirmed the weighted selector's behavior. Do not restart this testing from scratch or casually change the selector. First review the existing code and the recorded test evidence available in the active conversation/project.

Latest repository commit at handoff: `fd62ab7a13d6fbc25f5609d667c12ee52fc76f99` — “Document synthetic filter testing”.

## Next work, in priority order

1. Continue from the actual `0.4.1-alpha` code and the already completed synthetic selection observations.
2. Live-test race/class weighting and context-change reshuffling with real character contexts.
3. Verify a complete real shuffle-bag cycle has no repeats before the bag is exhausted and that every entry remains eligible.
4. Review joke quality, lore accuracy, timeline framing, and expand coverage without diluting the project's voice.
5. When testing is solid, prepare a tagged release and a CurseForge project page.

## Working rules for future assistance

- Treat the GitHub repository as the source of truth for code. Inspect the current files and recent commits before proposing or making code changes.
- Preserve working behavior. Make the smallest practical change that addresses the demonstrated issue.
- Do not claim something is tested unless it has actually been tested in the WoW: Forever client.
- Keep test commands private. Never let synthetic tests broadcast to public chat or consume the real joke shuffle bag.
- Do not repeat completed tests without a concrete reason. Build on the user's screenshots and observed results.
- Explain exactly which files change and why. Avoid unnecessary refactors and speculative feature creep.
- Keep compatibility with the Forever client and interface version `16001` in view.
- Maintain continuity: if context is missing, inspect the repo, this handoff, README, CHANGELOG, and recent commits before asking the user to reconstruct prior work.

## Project organization

Use the ChatGPT Project “Dad Jokes of Azeroth” as the ongoing workspace. Keep development discussions, in-game testing, joke/editorial work, and release planning in that Project. Keep this handoff and the GitHub repository as durable recovery points outside chat history.
