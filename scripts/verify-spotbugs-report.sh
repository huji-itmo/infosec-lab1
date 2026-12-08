#!/usr/bin/env bash
set -euo pipefail

# Count non-empty, non-comment Java source lines.
find src/main/java -type f -name '*.java' -exec cat {} + \
    | perl -0777 -ne 's!/\*.*?\*/!!gs; s!//.*!!gm; $n += grep { /\S/ } split /\n/; END { print "$n\n" }'
