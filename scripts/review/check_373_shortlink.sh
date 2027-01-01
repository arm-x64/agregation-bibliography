#!/bin/bash
# Inspect the archived ISBN-shortlink redirect only. Do not fetch merchant pages.
set -u
u=https://amzn.to/47yFShC
printf '%s\n' "$u"
curl -sS -I --max-time 10 "$u" | grep -iE '^HTTP|^location:' | cut -d'?' -f1
