#!/usr/bin/env bash
# Scaffold a new case study, add it to the index, then commit and push only that case study.
# Usage: ./new_case_study.sh <Case_Study_Name>    e.g. ./new_case_study.sh Fit_Track
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Usage: $0 <Case_Study_Name>" >&2
  exit 1
fi

NAME="$1"
CS_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="$CS_DIR/$NAME"

if [ -e "$TARGET" ]; then
  echo "Case study '$NAME' already exists at $TARGET" >&2
  exit 1
fi

STAGES=(1_Problem_Discovery 2_Problem_Finalization 3_Solution_Space 4_Design_Prototype 5_Dev_and_Build 6_Deploy_On_Vercel)

mkdir -p "$TARGET"
echo "# ${NAME//_/ }" > "$TARGET/README.md"
for d in "${STAGES[@]}"; do
  mkdir -p "$TARGET/$d"
  title="${d#*_}"
  echo "# ${title//_/ }" > "$TARGET/$d/README.md"
done

# Add the case study to the index
echo "- [${NAME//_/ }](./$NAME/)" >> "$CS_DIR/README.md"

cd "$CS_DIR"
git add -- "$NAME" README.md
git commit -m "Add case study: ${NAME//_/ }"
git push origin main
