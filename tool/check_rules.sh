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
  shift 2

  out=$(LC_ALL=C.UTF-8 grep -rlP "$pattern" lib --include='*.dart' 2>&1)
  status=$?

  if [ "$status" -gt 1 ]; then
    echo "the $label check could not run:"
    echo "$out"
    fail=1
    return
  fi

  bad=$(printf '%s\n' "$out" | grep -vF -e "$1" \
    $(for f in "$@"; do printf ' -e %s' "$f"; done) || true)
  if [ -n "$bad" ]; then
    echo "$label outside the files allowed to hold it:"
    echo "$bad"
    fail=1
  fi
}

# colours: one token file, and Colors.transparent is not a colour choice
check 'colour literal' 'Color\(0x|Colors\.(?!transparent)' \
  'lib/app/theme/tokens.dart'

# durations: one motion file
check 'duration literal' 'Duration\(milliseconds:' \
  'lib/app/motion.dart'

# Arabic text: copy in one file, fixtures in one, the digit map in the
# formatter. Anywhere else is a sentence that escaped review.
check 'Arabic text' '[\x{0600}-\x{06FF}]' \
  'lib/app/strings.dart' 'lib/data/demo.dart' 'lib/app/format/hct_format.dart'

exit $fail
