# CS 1.6 Deathmatch for 5Stack panels

Changed copy of [ReDeathmatch](https://github.com/ReDeathmatch/ReDeathmatch_AMXX) 1.0.0-b11 (MIT). All credit for the plugin goes to Sergey Shorokhov and its contributors.

Changes here:

- The settings are applied once more after `server.cfg` has run, so the values in the settings file win.
- Settings in `gamemode_deathmatch.json` may be numbers and true/false, not only text.
- The file sets the time limit (10 minutes).
- The version is marked as a manual build, which turns the update check off.
- `scripts/build-release.sh` compiles the plugins and builds the release zip.

It needs ReHLDS, ReGameDLL and ReAPI, which the CS 1.6 game server image of a 5Stack panel brings.
