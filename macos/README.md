# Optional: a movable Mac folder with a double-click launcher

Use this **instead of** the installed Mac method in the main guide if you prefer keeping the executable, launcher, logs and runtime state together. TetherKitNext is still installed separately in Applications. macOS and NetMerge may store system preferences elsewhere: this is not a guarantee of a completely self-contained app.

## Set it up once

1. Download [the official macOS universal archive](https://github.com/net-merge/net-merge/releases/latest/download/net-merge-macos-universal.tar.gz). If that asset name changes, use the [release page](https://github.com/net-merge/net-merge/releases/latest).
2. Extract the archive. Put its **`net-merge`** executable beside **`Start-NetMerge.command`** in this folder. There should be no extra folder between the two files.
3. Open Terminal. Type `cd `, including the space, drag this folder from Finder into Terminal, and press Return. This selects the folder wherever you put it.
4. Paste this and press Return:

```sh
chmod +x ./net-merge ./Start-NetMerge.command
```

5. Quit any existing NetMerge app. If `net-merge run` is printing statistics in another Terminal tab, stop that process with **Control+C** first.
6. Double-click **Start-NetMerge.command** in Finder. Enter your Mac password if asked. Nothing appears while typing it.
7. Confirm the NetMerge icon appears in the menu bar. You can then close the launcher Terminal tab. Reconnect TetherKitNext if necessary.

The launcher uses its own folder location, so spaces in the path are supported. It uses `nohup` to let the launched process survive closing its Terminal. A launch message alone is not proof that the engine started; check the icon and adapter traffic.

If macOS blocks the downloaded executable, consult the [current upstream guidance](https://github.com/net-merge/net-merge#troubleshooting) and verify your download source. Do not disable SIP or system-wide security protections.

## Stop, move or remove

- **Stop:** use NetMerge's menu → Quit. Reconnect TetherKitNext afterward if needed.
- **Move:** quit first, then move this whole folder. Launch the same `.command` file from the new location.
- **Start at sign-in:** leave this off for the movable-folder method, because saved startup paths can become stale when the folder moves.
- **Remove:** quit, turn off any NetMerge login item you enabled, then remove this folder. Remove TetherKitNext separately if you no longer need it.

`state/`, `net-merge.log`, and `launcher.log` are generated beside the launcher. Do not upload them or the downloaded executable into this guide's GitHub repository. The included `.gitignore` helps when using Git, but GitHub's browser uploader will not apply it for you.

The launcher is provided as source; its shell syntax has been checked, but it has not been executed on your Mac as part of preparing this guide.
