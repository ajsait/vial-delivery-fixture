#!/bin/sh
# The only check, run by CI on Linux. Each line of a cases file is
# "<expected output> <arguments...>": cases.txt for sum.sh, and
# ops/<name>.cases for ops/<name>.sh.
set -u
fail=0
run() { # script cases-file
	while read -r want args; do
		[ -n "$want" ] || continue
		# shellcheck disable=SC2086 # args is a list of words
		got=$(sh "$1" $args 2>&1 < /dev/null)
		if [ "$got" = "$want" ]; then echo "ok   $1 $args = $got"; else echo "FAIL $1 $args = $got, expected $want"; fail=1; fi
	done < "$2"
}
run sum.sh cases.txt
for c in ops/*.cases; do [ -e "$c" ] || continue; run "${c%.cases}.sh" "$c"; done
exit "$fail"
