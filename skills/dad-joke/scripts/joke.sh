#!/usr/bin/env bash
# Fetch a random dad joke from icanhazdadjoke.com (free, no API key)
set -euo pipefail

TERM="${1:-}"

if [ -n "$TERM" ]; then
  # Search for jokes about a specific topic
  curl -s -H "Accept: application/json" \
    "https://icanhazdadjoke.com/search?term=${TERM}" \
    | python3 -c "
import sys, json, random
data = json.loads(sys.stdin.read())
jokes = data.get('results', [])
if jokes:
    print(random.choice(jokes)['joke'])
else:
    print('No jokes found for that topic!')
"
else
  # Random joke
  curl -s -H "Accept: application/json" https://icanhazdadjoke.com/ \
    | python3 -c "import sys,json; print(json.loads(sys.stdin.read())['joke'])"
fi
