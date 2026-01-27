#!/bin/bash
#MISE description="Check formatting of .proto files, print unformatted files and exit non-zero if any found"

set -euo pipefail

out=$(buf format --diff)
if [ -n "$out" ]; then
    echo "Inconsistent protobuf formatting detected. Run 'mise run buf_fmt':"
    echo "$out"
    exit 1
fi
