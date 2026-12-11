# Sir Fallen TAS

A Tool Assisted Speedrun (TAS) playback/recording addon for [Sir Fallen](https://store.steampowered.com/app/2880990/Sir_Fallen/).

![Sir Fallen](SirFallen.png)

## Integration

1. Create a folder in `res://addons` called `tas`. Copy the `src/` folder here.

```
res://addons/tas/
  src/                 
    tas_input_controller.gd       
    tas_input_record.gd            
    tas_manager.gd
    tas_snapshot.gd
  README.md
  .gitignore
```

2. Add the TASManager as an autoload singleton. In Project -> Project Settings -> Globals -> Autoload set the path to: `res://addons/tas/src/tas_manager.gd` and the name to: `TASManager`.


3. Four of the original Sir Fallen source files were modified. Download the modified versions [here](https://drive.google.com/file/d/1FU3-pXjoDws_D8qfmLkovz8TExvqXzAj/view?usp=sharing) and replace them inside the project. 


## Controls (default keyboard keys)

| Key | Action |
|-----|--------|
| **T** | Toggle TAS. When off: opens the TAS menu to select/create a movie (also available in the pause menu). When on: disables TAS. |
| **O** | Play / pause playback |
| **Shift+O** | Reset playback to frame 0|
| **=** / **-** | Speed up / slow down playback |
| **R** | Start / stop recording |
| **K** | Toggle frame-step mode |
| **.** (period) | Advance one frame in frame-step (hold to auto-advance) |
| **,** (comma) | Step back one frame |
| **1–9** | Load save state slot |
| **Shift+1–9** | Save state slot |
| **H** | Hide / show the whole modded HUD (TAS panel, speed + fall readouts, FPS, dev and practice labels). Works with TAS off and during playback. Ignored while recording, which forces the HUD on. |


## Usage

### Enable TAS
Press **T** (or open the pause menu and click **TAS**) to open the TAS menu. Movies are shown in a vertical list and can be selected using Up/Down + Enter or by clicking. Choose **[ New Movie ]** to create a new one: type a name and press Enter, or leave the field blank for a default name (`Run_YYYYMMDD`). Once a movie is selected, the level resets and you are placed at Frame 0 — in the movie's own level if it has a `#level` header.

### Deleting a movie
Each movie row has a bin icon on the right. Clicking it opens a confirmation popup: *Are you sure you want to delete TAS "name"?* Use **Left/Right** to pick **Delete** or **Cancel**, then **Enter**; **Esc** cancels; both buttons are clickable. The popup always opens with **Cancel** highlighted, so a reflexive Enter never deletes anything. Deleting removes the movie's whole folder — the `.tas`, its `states.json`, and its `backups/`. There is no undo. **[ New Movie ]** has no bin.

### Recording
Press **R** to start recording from the current position. Frame-step is on by default when the TAS gets enabled, press **K** to toggle it off for real-time recording. Before any new recording session starts, the existing movie is backed up to `backups/` with a timestamp. Press **R** again to stop and save progress.

### Playback
Press **O** to toggle play/pause for the recording. When the TAS is initially enabled, starts playback from frame 0. When already in playback, pauses or resumes at the current frame. **Shift+O** always restarts playback from frame 0 regardless of current state.

### Resuming a session
To continue from where you left off: press **O** to play through the existing run (use **=** to increase speed if necessary) or use save states to jump around, then press **R** when you reach the point you want to record from. If you begin the recording before the end of the file, you will erase all of the frames that have been written beyond the current frame.

## File structure

Movies live in `user://tas/` (`%APPDATA%/SirFallenLevelEditor/tas/`), outside the project folder. In this fork they moved out of `res://tas/`; old movies are copied over once:

```
user://tas/
  movie1/                    - movie name that appears in the movie picker
    movie1.tas               - movie file (list of frame by frame inputs)
    states.json              - save state slots 1–9
    backups/
      20260410_143022.tas    - backup before each recording
  Run_20260410/
    Run_20260410.tas
    ...
```

## Movie file format

An optional header line comes first, naming the scene the movie was recorded in:

```
#level res://levels/challenges/challenge_3.tscn
```

Any line starting with `#` is ignored by the parser, so headers and comments are
safe to add by hand. The level is stamped automatically the first time you
record into a movie, and is used to load the right level when the movie is
selected and on every **Shift+O** reset. Movies without the header (anything
recorded before this existed) still work — they just reset into whatever level
is currently loaded, and get stamped the next time you record.

Input lines are `NUM FRAMES,Actions`. One line per sequence of identical inputs:

| Code | Input |
|------|-------|
| `L` | Left |
| `R` | Right |
| `D` | Down |
| `J` | Jump |
| `P` | Pause |
| `E` | Action / Interact |
| `X` | Reset Level |
| `S` | Reset Platforms |

Example:
```
 35,R,J
 10,R
 60,L
```

This example would input Right and Jump for 35 frames, then Right for 10 frames and then Left for 60 frames.

TAS files can be edited manually but they are automatically created and edited when in record mode. I would recommend disabling the TAS before making manual edits to avoid de-sync. 


## Implementation notes

- In addition to the TAS overlay, the TAS manager also displays a constant overlay for the current max horizontal velocity. This is because bhops and ground coyote jumps increase the max horizontal velocity by different amounts depending on which frame you jump. This overlay allows the user to get visual feedback for frame-perfect inputs.

- The `,` key can only step back up to 600 frames. Snapshots older than that are dropped to save on memory.

- Each save state carries its own 30-frame step-back history, captured from the live buffer at the moment you saved it. After loading a state you can immediately step back up to 30 frames. That window is rebuilt from the slot every time you load it, so it never runs out. Stepping back past it does nothing, and a state saved before this feature existed (or loaded from disk on a fresh launch) starts with an empty window -- play forward and re-save to fill it.

- The `.tas` file is written to disk when you switch to playback, stop recording (**R**), disable TAS (**T**) or quit the game. It is not written every frame.

## Known limitations

- Coyote jumps off of moving platforms are prone to desync between recording and playback (specifically when using them to gain large amounts of speed). There isn't a known fix yet.
- Deaths, respawns, and interacting with objects use real-time timers in the game code (they keep counting while frame-stepping), so the number of physics frames use is not deterministic. Try to avoid deaths and interactions to prevent desync

## License

MIT License. See LICENSE for details.
