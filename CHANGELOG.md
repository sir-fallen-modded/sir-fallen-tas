# TAS

## 1.0.0
- The TAS label hides while the pause menu is open, and the TAS pause button is hidden on public levels (where the TAS is off).
- The TAS from the level editor build, as its own mod (the speed readouts and practice mode are the Practice mod).
- The Mods page says that with Uncapped FPS the TAS still runs at 60 FPS.
- Public version (still 1.0.0): manifest 2. The TAS tells Mod API what it does
  through the SF API (`sfmods/tas/sf_api.gd`): it is the player's input
  provider while on, a mode (runs are assisted, it owns the keyboard, recording
  keeps the HUD on), and adds its own "TAS" pause button. It reserves the
  `ghost_online` keys (O) itself instead of the old `tas_keys` flag. No TAS keys
  while the level editor is open.
- `sync.json` (the friends-test copy rules from the level editor fork) is gone:
  this repo is the source now. It is in the git history.
