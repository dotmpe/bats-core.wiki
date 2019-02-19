#!/usr/bin/env bash
test ${SHLVL:-0} -le ${lib_lvl:-0} && status=return || { lib_lvl=$SHLVL && set -euo pipefail -o posix && status=exit ; } # Inherit shell or init new

test -z "${scm_nok:-}" || $status $scm_nok

: "${LOG:="/srv/project-local/user-scripts/tools/sh/log.sh"}"
test -x "${LOG:-}" || exit 103

: "${PROJECT_BASE:="`git rev-parse --show-toplevel`"}"

: "${max_lines_per_check:=10}"
: "${keep_going:=1}"

: "${fail_cnt:=0}"
: "${pass_cnt:=0}"
: "${step:=$(( $pass_cnt + $fail_cnt ))}"

c_nr=015
c_lbl="Categorized/Sidebar-link check"
_015_stat=

{
  for file in $(git diff --cached --name-only)
  do
    test -e "$file" || continue # Ignore deleted (assuming it is, or renamed)
    step=$(( $step + 1 ))

    bn=$(basename "$file")
    case "$bn" in .* | *.sh ) continue ;; esac
    bn=$(basename "$file" .md)
    case "$bn" in _Sidebar|_Footer|Home|main|ChangeLog ) continue ;; esac

    grep -qi "\[\[$bn\]\]" "_Sidebar.md" && continue

    grep -Eq '#{6} Category: [A-Za-z][A-Za-z0-9\ \/_-]+$' "$file" &&
      continue

    echo "# TODO: categorize $file"
    test ${keep_going} -ne 0 && {
      $status 1
    } || {
      fail_cnt=$(( $fail_cnt + 1 ))
      _060_stat=1
    }

  done

  : "${CMD:=$(basename -- "$0" .sh)}"
  test $step -gt $(( $pass_cnt + $fail_cnt )) ||
    $LOG "warn" "$CMD" "No staged files to check!" "$step <= $(( $pass_cnt + $fail_cnt ))"

  export step
  pass_cnt=$(( $step - $fail_cnt ))
  test $fail_cnt -eq 0 &&
    echo "Pass [$c_nr] $c_lbl done: $pass_cnt/$step" >&2 ||
    echo "Fail [$c_nr] $c_lbl errored: $pass_cnt/$step" >&2
  $status $_015_stat

} | head -n ${max_lines_per_check}

# Copy: U-S-wiki:
