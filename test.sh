#!/bin/sh
# The only check, run by CI on Linux. Each line of a cases file is
# "<expected output> <arguments...>": cases.txt for sum.sh, and
# ops/<name>.cases for ops/<name>.sh. A script without cases, or one that
# exits non-zero, fails.
set -u
fail=0
run() { # script cases-file
	grep -q '[^[:space:]]' "$2" 2> /dev/null || { echo "FAIL $1: no cases in $2"; fail=1; return; }
	while read -r want args || [ -n "$want" ]; do
		[ -n "$want" ] || continue
		# shellcheck disable=SC2086 # args is a list of words
		got=$(sh "$1" $args 2>&1 < /dev/null); rc=$?
		if [ "$rc" = 0 ] && [ "$got" = "$want" ]; then echo "ok   $1 $args = $got"
		else echo "FAIL $1 $args = $got (exit $rc), expected $want"; fail=1; fi
	done < "$2"
}
run sum.sh cases.txt
for s in ops/*.sh; do [ -e "$s" ] || continue; run "$s" "${s%.sh}.cases"; done
exit "$fail"
