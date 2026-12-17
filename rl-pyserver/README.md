## rl-pyserver

This is not part of the Godot binary / game itself, but rather a separate component. It acts as a TCP server (on `127.0.0.1:4004`) which communicates with Godot for RL activities.

### Requirements
Python 3.10 or newer (`numpy==2.2.4` does not support older versions). On macOS the system `python3` is 3.9, so use one from Homebrew (e.g. `python3.12`).

### Quick start
Run `./run.sh`. On the first run it creates the venv and installs the dependencies, then it starts the server. Later runs start the server right away.

### How to run manually
1. Create & activate a Python virtual environment with `python3.12 -m venv venv; source venv/bin/activate`
2. Install Python dependencies with `pip install -r requirements.txt`.
3. Run the server with `python main.py`. Wait for `Waiting for connection...`.
4. Start the game in Godot. The enemies connect to the server on their own.
