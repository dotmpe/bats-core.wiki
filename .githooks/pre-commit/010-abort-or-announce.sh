#!/usr/bin/env bash
test ${SHLVL:-0} -le ${lib_lvl:-0} && status=return || { lib_lvl=$SHLVL && set -euo pipefail -o posix && status=exit ; } # Inherit shell or init new

test -z "${scm_nok:-}" || $status $scm_nok

test 1 -eq "${quiet:-0}" || {
  test 0 -eq "${fortune_intro:-0}" && {
    echo "This is the pre-commit hook. Did you read About? Good luck!" >&2
  } || {
    : "${fortunes:=.fortune.txt}"
    lines=$(wc -l "$fortunes"|awk '{print $1}')
    test $lines -gt 1 || $status 0
    line=$(( RANDOM%lines + 1 ))
    head -n +$line $fortunes | tail -n 1 >&2
  }
}
# Copy: U-S-wiki:
