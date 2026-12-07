#!/usr/bin/env bash
# Checks every rule against the fixtures: each rule fires on fixtures/bad.md, at
# the line expected, and nothing fires on fixtures/good.md. A rule added to
# PlainProse/ without a line here fails the run.
set -euo pipefail
cd "$(dirname "$0")"

# rule|line in fixtures/bad.md
expected=(
    "EmDashDensity|5"
    "ContrastNot|7"
    "WorthPhrases|9"
    "HollowAdverbs|11"
    "StockPhrases|13"
    "Hedging|15"
    "ThroatClearing|17"
    "WordyPhrases|19"
    "EmDashDensity|21"
    "EmDashDensity|23"
)

fail=0
got="$(vale --output line --no-exit fixtures/bad.md)"
for e in "${expected[@]}"; do
    rule="${e%%|*}" line="${e##*|}"
    if grep -q "^fixtures/bad.md:${line}:[0-9]*:PlainProse.${rule}:" <<<"$got"; then
        echo "ok    ${rule} fires on bad.md:${line}"
    else
        echo "FAIL  ${rule} does not fire on bad.md:${line}"
        fail=1
    fi
done

for f in PlainProse/*.yml; do
    rule="$(basename "$f" .yml)"
    if ! printf '%s\n' "${expected[@]}" | grep -q "^${rule}|"; then
        echo "FAIL  ${rule} has no expected line in test.sh"
        fail=1
    fi
done

extra="$(grep -c . <<<"$got" || true)"
if [ "$extra" -ne "${#expected[@]}" ]; then
    echo "FAIL  bad.md raised ${extra} alerts, expected ${#expected[@]}:"
    echo "$got"
    fail=1
fi

clean="$(vale --output line --no-exit fixtures/good.md)"
if [ -z "$clean" ]; then
    echo "ok    good.md raises nothing"
else
    echo "FAIL  good.md raised alerts:"
    echo "$clean"
    fail=1
fi
exit "$fail"
