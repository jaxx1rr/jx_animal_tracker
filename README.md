# JX Animal Tracker

Looking for a rare animal? Choose a family and listen for the higher-pitched ping.

JX Animal Tracker puts a 360-degree radar in the top-left corner of your screen. You're at the center, and the top of the radar points where your camera is looking.

## How to read the radar

- **All Animals** shows every nearby animal the game reports, with no sound.
- **Choose a family** to track its common and rare variants together. Other animals stay visible as tiny, silent dots.
- **Green** marks ordinary contacts, **yellow** marks the highlighted ordinary animal, and **orange** marks rare or legendary animals.
- When the sweep crosses a match, you hear a short beep. Rare and legendary animals get a higher pitch. Volume stays the same at every distance.
- The counter shows matches. The readout shows the highlighted animal and its horizontal distance. Brackets mark the nearest rare or legendary match, or the nearest ordinary match if there are no rare or legendary ones.

## Controls

| Key | Action |
| --- | --- |
| F8 | Show or hide the radar (hidden by default) |
| + / - | Cycle animal families. Hold to scroll faster. |

Choose All Animals or one of 99 animal families. The main keyboard and numpad both work. Your last filter is remembered between sessions.

## Requirements

- VISE on PC. Tested with VISE 0.9.8 and game build 1.0.2.1.

## Installation

1. Close the game and make sure VISE is installed.
2. Copy the `scripts` folder from the ZIP into the folder containing `vodka.exe` (or whatever launcher you use). Merge the folders if prompted.
3. Launch the game and enter free roam. The radar starts hidden. Press **F8** to toggle it.

## Range and limitations

The radar covers 60 metres horizontally, up to 5 metres above you and 10 metres below. It only shows living animals returned by the game's nearby list. Some animals may be missing or appear as Wildlife. The tracker does not spawn animals or change discovery progress.

## Uninstall

Close the game and remove `scripts/jx_animal_tracker.luau` and the `scripts/jx_animal_tracker/` sound folder.

## Credits

Animal names, discovery IDs, and variant classifications adapted from CompletionistVI v1.6.0 by bigFloofster. The MIT license notice is included in the tracker script.
