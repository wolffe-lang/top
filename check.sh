#!/bin/sh
set -eu

wolf=${WOLF:-wolf}
# "$wolf" fmt --check ./*.lu
"$wolf" build top.lu -o top
output=$(./top -b -n 1)

case "$output" in
    *'    PID USER      PR  NI    VIRT    RES    SHR    PPID        UID  nTH  %MEM S COMMAND'*) echo 'ok: heading' ;;

	*) echo 'FAILED: heading' >&2; exit 1 ;;
esac

case "$output" in
	*' R top'*) echo 'ok: this process' ;;
	*) echo 'FAILED: this process' >&2; exit 1 ;;
esac

"$wolf" test .
