#!/usr/bin/env sh
# Three rules, enforced instead of remembered.
# Run from the app folder: sh ../tool/check_rules.sh
#
# Each check separates "no matches" (a pass) from "the check could not
# run" (a failure), because a grep that errors looks exactly like a
# clean codebase if you only look at the exit code.
set -u
fail=0

check() {
  label="$1"
  pattern="$2"
  allowed="$3"

  out=$(LC_ALL=C.UTF-8 grep -rlP "$pattern" lib --include='*.dart' 2>&1)
  status=$?

  if [ "$status" -gt 1 ]; then
    echo "the $label check could not run:"
    echo "$out"
    fail=1
    return
  fi

  bad=$(printf '%s\n' "$out" | grep -vF "$allowed" || true)
  if [ -n "$bad" ]; then
    echo "$label outside $allowed:"
    echo "$bad"
    fail=1
  fi
}

check 'colour literal'   'Color\(0x|Colors\.'          'lib/app/theme/tokens.dart'
check 'duration literal' 'Duration\(milliseconds:'     'lib/app/motion.dart'
check 'Arabic text'      '[\x{0600}-\x{06FF}]'         'lib/app/strings.dart'

exit $fail
