# TAS

Tool-assisted speedruns for Sir Fallen: record a run one frame at a time into a
movie, then play it back.

A mod for the [Sir Fallen Mod Manager](../../sf-mod-manager/README.md).
Repo: `https://github.com/<org>/tas` (TODO: org name).

## What it does

- Press T, or pick TAS in the pause menu, to choose a movie or make a new one.
  The level restarts at frame 0 with frame-step on.
- Press R to record from where you are, and R again to stop and save.
- Save states in nine slots.
- With Uncapped FPS on, the TAS still runs at 60 FPS.

Movies are saved in the modded save folder, under `user://tas/`.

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

The TAS frees the keys of two game actions (ghost online and countdown) for its
own keys while it is on.

## Leaderboards

A run with the TAS on at any point never reaches a leaderboard.

## Requirements

- Sir Fallen on Steam, run through the Sir Fallen Mod Manager.
- Sir Fallen Core 1.0.0 or newer (built into the manager).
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
[sf-sdk/CONTRIBUTING.md](../../sf-sdk/CONTRIBUTING.md)).

The files under `res/addons/tas/` come from Frogorian's level editor fork
(`sfmod sync tas`, `sync.json`). Change them there, or tell Frogorian, or `sync` will
overwrite your change.

## Status

Moving to the SF API (sf_api 2) for the public version. Until then it runs on
Core's bridge for old mods. Version stays `1.0.0` until the public release.

## Contributing and rules

[CONTRIBUTING.md](CONTRIBUTING.md). Every listed mod follows the
[mod rules](../../sf-mods-index/MOD_RULES.md).

## Licence

MIT. See [LICENSE](LICENSE).
