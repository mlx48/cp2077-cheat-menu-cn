#!/usr/bin/env bash
set -u
game_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$game_dir" || exit 1
"$game_dir/engine/tools/scc" -compile "$game_dir/r6/scripts"
"$game_dir/engine/tools/inputloader.pl"
exec "$game_dir/Cyberpunk2077.app/Contents/MacOS/Cyberpunk2077" "$@"
