#!/bin/sh
set -eu

wolf=${WOLF:-wolf}
# "$wolf" fmt --check ./*.lu
"$wolf" build top.lu -o top
output=$(./top -b -n 1)

case "$output" in
	'    PID S COMMAND'*) echo 'ok: heading' ;;
	*) echo 'FAILED: heading' >&2; exit 1 ;;
esac

"$wolf" test .