#!/bin/sh
# The fixture's only check: every line of cases.txt is "<expected> <args...>".
set -u
fail=0
while read -r want args; do
	[ -n "$want" ] || continue
	# shellcheck disable=SC2086 # args is a list of words
	got=$(sh sum.sh $args)
	if [ "$got" = "$want" ]; then echo "ok   sum $args = $got"; else echo "FAIL sum $args = $got, expected $want"; fail=1; fi
done < cases.txt
exit "$fail"
