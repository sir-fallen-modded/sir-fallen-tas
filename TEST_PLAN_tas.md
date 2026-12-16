> **Merged into [sf-sdk/TEST_PLAN.md](https://github.com/sir-fallen-modded/sf-sdk/blob/main/TEST_PLAN.md) (Wave 3, 2026-12-12). Follow that one; this file is kept for reference.**

# Test plan: TAS on the SF API (area B, 2026-12-11) — ALL UNTESTED

Nothing here has run in the game. The agent never starts the game or Godot.

What changed: the TAS registers with Mod API itself (`sfmods/tas/sf_api.gd`):
input provider (SPEC 3.3), mode (3.5) and its "TAS" pause button (3.6). It
used to be read by Mod API directly (`TASManager` stub, then Mod API's v1 bridge).
The movie code itself is unchanged. It reserves `ghost_online` /
`controller_ghost_online` (the O key) through the manifest instead of the
`tas_keys` flag; it no longer reserves `countdown` (Practice does that).

Use the next-edition manager with the new Mod API. Movies live in
`%APPDATA%\SirFallenModdedNext\tas`. To replay an old movie, copy one folder
from `%APPDATA%\SirFallenModded\tas\` (the friends-test modded save) into it
by hand first.

### T1. It loads and registers (UNTESTED)
- [ ] Turn on TAS only. Play. The game reaches a level.
- [ ] `sf_report.json`: `registrations.tas` has `input_provider`, `mode`,
      `pause_button`; no ModAPI warning about hooks the manifest doesn't list.
- [ ] The pause menu has a "TAS" button after Customization, then "Mods".
      Pressing it closes the pause menu and opens the movie picker.
- [ ] T opens the same picker.

### T2. Replay an old movie (SPEC 15.5) (UNTESTED)
- [ ] Pick the copied old movie. The level restarts at frame 0. Press O: it
      plays back exactly as it did in the friends test (same route, same
      finish frame and time).
- [ ] During playback, Esc and the reset keys on the keyboard do nothing
      (playback locks the keyboard).
- [ ] Moving platforms reset when the movie presses the platform reset key, on
      the same frame as before.

### T3. Record and replay a new movie (SPEC 15.5) (UNTESTED)
- [ ] New movie, frame-step (K, period), record (R) a short run with jumps,
      a wall jump, a pause and a platform reset. Stop with R.
- [ ] While recording the modded HUD stays on: H does nothing.
- [ ] Shift + O, then O: the playback matches what you recorded, frame for frame.
- [ ] Save states (Shift + 1, then 1) still work.

### T4. Assisted runs and keys (UNTESTED)
- [ ] Finish a level with the TAS on: no leaderboard submit (`run_assisted`).
- [ ] O does nothing as the game's ghost key while modded (reserved). With TAS
      only (no Practice), `sf_report.json` `reserved_actions` lists only
      `ghost_online` and `controller_ghost_online`.
- [ ] Ctrl+R (the game's shortcut) does nothing while the TAS is on.
- [ ] With the movie picker open, H does nothing.

### T5. With the other mods (UNTESTED)
- [ ] TAS + Uncapped FPS at 240: turning the TAS on drops to 60 FPS / 60 ticks;
      T to turn it off goes back to 240.
- [ ] TAS + Practice: turning the TAS on turns practice mode and teleport mode off.
- [ ] TAS + Level Editor: open the level editor from the pause menu while the
      TAS is on. The TAS turns off. In the editor (and its quick Play), T does
      nothing. Back in the game, T works again.

Fails? Send `sf_report.json` and `%APPDATA%\SirFallenModdedNext\logs\godot.log`.
