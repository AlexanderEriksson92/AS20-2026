#!/bin/bash

set -e

if [ "$#" -ne 1 ]; then
    echo "Användning: $0 <shadow-fil>"
    exit 1
fi

INPUT="$1"
WORDLIST="/usr/share/wordlists/rockyou.txt"
TEMP_HASH=$(mktemp)

cleanup() {
    rm -f "$TEMP_HASH"
}
trap cleanup EXIT

if [ ! -f "$INPUT" ]; then
    echo "Fel: Shadow-filen hittades inte."
    exit 1
fi

if [ ! -f "$WORDLIST" ]; then
    echo "Fel: rockyou.txt saknas."
    exit 1
fi

awk -F: 'NF >= 2 && $2 ~ /^\$y\$/ {print $1 ":" $2}' "$INPUT" > "$TEMP_HASH"

if [ ! -s "$TEMP_HASH" ]; then
    echo "Fel: Ingen yescrypt-hash hittades."
    exit 1
fi

john --wordlist="$WORDLIST" "$TEMP_HASH"
john --show "$TEMP_HASH"
