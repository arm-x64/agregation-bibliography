#!/usr/bin/env bash
# Inspect the archived ISBN-shortlink redirect only. Do not fetch merchant pages.
set -u
for u in https://amzn.to/49chAuW https://amzn.to/47OXGDQ https://amzn.to/3JOTPi9 https://amzn.to/3YhFcpM; do
  printf '%s\n' "$u"
  curl -sS -I --max-time 10 "$u" | grep -iE '^HTTP|^location:' | cut -d'?' -f1
done
