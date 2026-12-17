A 2D game that opens up a wide range of possibilities, with unique abilities,
a journey based on player choices and a strong focus on efficient resource management.
It features an intriguing plot and a twist that sparks your curiosity.
Health means currency and your progress depends on what decisions you take.
Enemies are trained with reinforcement learning and get better and better at defeating you.
This game was developed under the theme "1HP" during a hackaton in 48h alongside two teammates
and won second place from Amazon Games.

### How to run
Requirements: [Godot 4.4+](https://godotengine.org/download) and Python 3.10+.

1. **Build the Ren'Py ending** (once after cloning, and after changing `Ren'Py/project`):
   ```sh
   ./Ren'Py/build.sh
   ```
   On Windows, see [`Ren'Py/README.md`](Ren'Py/README.md).
2. **Start the RL server** and leave it running:
   ```sh
   ./rl-pyserver/run.sh
   ```
   The first run sets up a venv and installs the dependencies, which takes a few minutes. On Windows, follow the manual steps in [`rl-pyserver/README.md`](rl-pyserver/README.md).
3. **Run the game**: open `project.godot` in Godot and press F5.

### Build status
![Linux Build](https://github.com/ErikoNitu/joc/actions/workflows/build-godot-linux.yml/badge.svg)
![Mac Build](https://github.com/ErikoNitu/joc/actions/workflows/build-godot-mac.yml/badge.svg)
![Windows Build](https://github.com/ErikoNitu/joc/actions/workflows/build-godot-win.yml/badge.svg)
