#!/bin/sh
# The tap's offline checks, one JUnit case each: binding, source transports, brew audit and brew style.
# Livecheck and the bump dry run read upstream state, so they stay informational in bin/check-tap-live.sh.
set -eu
# shellcheck source=/dev/null
. ./bin/macos-env.sh
if [ "${GITHUB_ACTIONS:-}" = true ]; then
  export XDG_CONFIG_HOME="$RUNNER_TEMP/tap-config"
fi
token="${HOMEBREW_GITHUB_API_TOKEN:-${GH_TOKEN:-${GITHUB_TOKEN:-}}}"
if [ -n "$token" ]; then
  export HOMEBREW_GITHUB_API_TOKEN="$token"
fi
mkdir -p reports/test

cases=''
total=0
failed=0
check() {
  name="$1"
  shift
  total=$((total + 1))
  status=0
  log="$("$@" 2>&1)" || status=$?
  printf '%s\n' "$log"
  if [ "$status" -eq 0 ]; then
    cases="$cases    <testcase classname=\"tap\" name=\"$name\"/>
"
  else
    failed=$((failed + 1))
    escaped="$(printf '%s' "$log" | tr -d '\000-\010\013\014\016-\037' | sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g' -e 's/"/\&quot;/g')"
    cases="$cases    <testcase classname=\"tap\" name=\"$name\"><failure message=\"exit $status\">$escaped</failure></testcase>
"
  fi
}
report() {
  cat >reports/test/tap.xml <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<testsuites tests="$total" failures="$failed">
  <testsuite name="tap" tests="$total" failures="$failed">
$cases  </testsuite>
</testsuites>
EOF
  exit $((failed != 0))
}
# shellcheck disable=SC2329 # check() runs it
bound_to_checkout() {
  test "$(git -C "$(brew --repo rubio-enterprises/tap)" rev-parse HEAD)" = "$(git rev-parse HEAD)"
}
# shellcheck disable=SC2329 # check() runs it
style() {
  tap="$(brew --repo rubio-enterprises/tap)"
  brew style "$tap/Formula" "$tap/Casks"
}

check 'the tap binds to this checkout' bin/tap-bind.sh
if [ "$failed" -ne 0 ]; then
  report
fi
check 'the bound tap is this checkout' bound_to_checkout
check 'formulas and casks fetch over HTTPS' ruby scripts/check-source-transports.rb
check 'brew audit passes for every formula' brew audit --formula --tap rubio-enterprises/tap
check 'brew audit passes for every cask' brew audit --cask --tap rubio-enterprises/tap
check 'brew style passes' style
report
