#!/usr/bin/env bash
# Read public short-link redirect headers only, never visit merchant destination or include tracking.
set -u
for u in https://amzn.to/49bZhpJ https://amzn.to/47JSAsv https://amzn.to/2RNwS0o https://amzn.to/3I9cW2Z https://amzn.to/2fH9KRQ https://amzn.to/3RMmJix https://amzn.to/2Ja7Zs8; do
 printf '%s\n' "$u"
 curl -sS -I --max-time 12 "$u" | grep -iE '^HTTP|^location:' | cut -d'?' -f1
 sleep 1
done
# Exact old Dunod URL, no substitute guessed slug.
u=https://www.dunod.com/sciences-techniques/sciences-fondamentales/mathematiques/master-et-doctorat-capes-agreg/guide-du-calcul-avec-les-logicie
printf '%s\n' "$u"
curl -sS -I --max-time 12 "$u" | grep -iE '^HTTP|^location:' | cut -d'?' -f1
