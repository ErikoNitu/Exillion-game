## Ren'Py ending

The ending is a small Ren'Py game that `Scenes/bear.gd` launches when the player touches the bear.

- `project/` holds the sources (scripts in `project/game/*.rpy`, images in `project/game/images` and `project/game/gui`). Edit these.
- `END_GAME-1.0-pc/END_GAME-1.0-pc/` is the build the bear launches. It is generated and not kept in git.

### Build
Run `./build.sh` once after cloning, and again after changing the sources. It downloads the Ren'Py 8.3.7 SDK into a temporary folder, builds the game for Windows, Mac and Linux, and deletes the SDK afterwards. Works on macOS and Linux.

On Windows: install the [Ren'Py 8.3.7 SDK](https://www.renpy.org/release/8.3.7), open `Ren'Py/project` in the Launcher, choose **Build Distributions** → **Windows, Mac, Linux for Markets**, and copy the contents of the resulting `END_GAME-1.0-market` folder into `Ren'Py/END_GAME-1.0-pc/END_GAME-1.0-pc`.
