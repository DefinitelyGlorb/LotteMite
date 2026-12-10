#!/bin/sh
printf '\033c\033]0;%s\a' LotteMite
base_path="$(dirname "$(realpath "$0")")"
"$base_path/LotteMite.x86_64" "$@"
