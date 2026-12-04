#!/bin/sh
set -eu
s=/var/lib/emotive-toys r=$s/repository.git u=https://github.com/dotpoly/emotive-toys.git
[ -d "$r" ] || git init --bare --object-format=sha256 "$r"
git --git-dir="$r" fetch --depth=1 "$u" main
c=$(git --git-dir="$r" rev-parse FETCH_HEAD)
mkdir -p "$s/releases"; d=$s/releases/$c
[ -d "$d" ] || { t=$(mktemp -d "$s/releases/.new.XXXXXX"); git --git-dir="$r" archive "$c" | tar -x -C "$t"; test -s "$t/index.html"; mv "$t" "$d"; }
ln -sfn "$d" "$s/current"
