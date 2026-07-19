#!/bin/sh
set -eu

if [ "$#" -lt 1 ]; then
  echo "Usage: mise run build <ios|android|web> [flavor] [flutter build arguments...]" >&2
  exit 64
fi

platform="$1"
shift

flavor="dev"
if [ "$#" -gt 0 ] && [ "${1#-}" = "$1" ]; then
  flavor="$1"
  shift
fi

case "$platform" in
  ios)
    exec fnox exec --profile "$flavor" --if-missing error -- \
      flutter build ios --flavor "$flavor" "$@"
    ;;
  android)
    exec fnox exec --profile "$flavor" --if-missing error -- \
      flutter build appbundle --flavor "$flavor" "$@"
    ;;
  web)
    exec fnox exec --profile "$flavor" --if-missing error -- \
      flutter build web "$@"
    ;;
  *)
    echo "Unsupported platform: $platform (expected ios, android, or web)" >&2
    exit 64
    ;;
esac
