#!/bin/bash
# Keep this launcher beside the official net-merge executable.
set -e
cd -- "$(dirname -- "$0")"
BASE_DIR="$PWD"

if [ ! -x "$BASE_DIR/net-merge" ]; then
  printf '%s\n' 'The net-merge executable is missing or not executable.' 'Follow macos/README.md, then try again.'
  read -r -p 'Press Return to close. ' _
  exit 1
fi

mkdir -p "$BASE_DIR/state"
printf '%s\n' 'Quit any other NetMerge copy before continuing.' 'This starts the menu-bar app with administrator permission.'
sudo -v || exit 1
sudo -n /usr/bin/nohup "$BASE_DIR/net-merge" tray \
  -state-dir "$BASE_DIR/state" \
  -log "$BASE_DIR/net-merge.log" \
  </dev/null >"$BASE_DIR/launcher.log" 2>&1 &
printf '%s\n' 'Launch requested. Check the NetMerge menu-bar icon before closing this tab.' 'If it does not appear, inspect launcher.log in this folder.'
