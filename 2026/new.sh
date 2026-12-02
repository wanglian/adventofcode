#!/bin/bash
set -euo pipefail

usage() {
  cat <<EOF
Usage: $(basename "$0") <day>

Generate dayNN.rb from skeleton.rb and an empty input/dayNN.txt.

Arguments:
  day    Day number, 1-25 (e.g. 1 or 01)

Options:
  -h, --help    Show this help

Example:
  ./new.sh 01
EOF
}

if [[ $# -eq 0 || "$1" == "-h" || "$1" == "--help" ]]; then
  usage
  [[ $# -eq 0 ]] && exit 1 || exit 0
fi

if [[ ! "$1" =~ ^[0-9]{1,2}$ ]] || (( 10#$1 < 1 || 10#$1 > 25 )); then
  echo "Error: day must be a number between 1 and 25 (got '$1')" >&2
  echo >&2
  usage >&2
  exit 1
fi

day=$(printf "%02d" "$((10#$1))")

cd "$(dirname "$0")"

if [[ -e "day$day.rb" ]]; then
  echo "Error: day$day.rb already exists" >&2
  exit 1
fi

sed -e "s/{day}/$day/g" skeleton.rb > "day$day.rb"
touch "input/day$day.txt"
git add "day$day.rb" "input/day$day.txt"

echo "Created day$day.rb and input/day$day.txt"
