#!/bin/sh
set -eu

if [ "$#" -lt 1 ]; then
  echo "Usage: mise run debug <flavor> [flutter run arguments...]" >&2
  exit 64
fi

flavor="$1"
shift

exec fnox exec --profile "$flavor" --if-missing error -- \
  flutter run --flavor "$flavor" "$@"
