# TAS

Tool-assisted speedruns for Sir Fallen: record a run one frame at a time into a
movie, then play it back.

A mod for the [Sir Fallen Mod Manager](https://github.com/sir-fallen-modded/sf-mod-manager/blob/main/README.md).
Repo: https://github.com/sir-fallen-modded/sir-fallen-tas

## What it does

- Press T, or pick TAS in the pause menu, to choose a movie or make a new one.
  The level restarts at frame 0 with frame-step on.
- Press R to record from where you are, and R again to stop and save.
- Save states in nine slots.
- With Uncapped FPS on, the TAS still runs at 60 FPS.

Movies are saved in the mods' folder (`%APPDATA%\SirFallenModded`, not your game save), under `user://tas/`.

## Keys

| Key | What it does |
|---|---|
| T | Open the TAS menu. With the TAS on, turn it off. |
| R | Start or stop recording |
| O | Play or pause playback |
| Shift + O | Restart playback from frame 0 |
| = and - | Speed playback up or slow it down |
| K | Turn frame-step on or off |
| . (period) | Advance one frame with the inputs you are holding. Hold to keep advancing. |
| , (comma) | Step back one frame |
| 1 to 9 | Load a save state |
| Shift + 1 to 9 | Save a state to that slot |
| H | Toggles the modded HUD. Recording keeps it on. |

The TAS takes the O key from the game's "ghost online" action (keyboard and
controller) for its own use while the mod is on (`reserved_actions` in the
manifest).

## Leaderboards

A run with the TAS on at any point never reaches a leaderboard.

## Requirements

- Sir Fallen on Steam, run through the Sir Fallen Mod Manager.
- Sir Fallen Mod API 1.0.0 or newer (built into the manager).
- Works with Practice, Uncapped FPS and the Level Editor.

## Build and test

From `../../sf-sdk` (see its README for setup):

```powershell
.\sfmod.ps1 check tas
.\sfmod.ps1 build tas      # dist\tas-1.0.0.zip
```

To try a change in the game, add this folder in the manager with **Add mod
folder**. It is zipped again on every launch. Modded play has its own save
(see "Testing in the game safely" in
[sf-sdk/CONTRIBUTING.md](https://github.com/sir-fallen-modded/sf-sdk/blob/main/CONTRIBUTING.md)).

This repo is the source of the mod: change the files here. (In the friends
test they were copied from Frogorian's level editor fork with `sfmod sync`; that
`sync.json` is gone, it is in the git history.) How the TAS talks to Mod API is in
`res/sfmods/tas/sf_api.gd`.

## Status

On the SF API (manifest 2, sf_api 2): input provider, mode and pause button.
Not yet tested in the game: see [TEST_PLAN_tas.md](TEST_PLAN_tas.md). Version
stays `1.0.0` until the public release.

## Contributing and rules

[CONTRIBUTING.md](CONTRIBUTING.md). Every listed mod follows the
[mod rules](https://github.com/sir-fallen-modded/sf-mod-manager/blob/main/index/MOD_RULES.md).

## Licence

MIT. See [LICENSE](LICENSE).
