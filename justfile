# Run the rules against the fixtures.
test:
    ./test.sh

# Check this repo's own prose with its own style; any finding fails.
check:
    #!/usr/bin/env bash
    set -euo pipefail
    out="$(vale --output line --no-exit README.md CHANGELOG.md AGENTS.md docs)"
    if [ -n "$out" ]; then echo "$out"; exit 1; fi
