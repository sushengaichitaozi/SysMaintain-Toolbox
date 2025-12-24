#!/bin/bash
# Find Large Files Script
# Usage: ./find_large_files.sh [directory] [size_in_MB]

DIR=${1:-.}
SIZE=${2:-100}

echo "=== Finding files larger than ${SIZE}MB in ${DIR} ==="
find "$DIR" -type f -size +${SIZE}M -exec ls -lh {} \; 2>/dev/null | sort -k5 -hr
