from pathlib import Path
p=Path("data/review/metadata/README.md")
s=p.read_text()
counts={"Records":2310,"Blank ISBN":2090,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1704,"Unspecified edition label":2083,"Missing publisher":978,"Blank displayed author":42,"Partial author list":11,"Unresolved author credits":7}
lines=s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i]=line+" After batch 018 |"
    elif line.startswith("|---|"):
        lines[i]=line+"---:|"
    elif line.startswith("| "):
        key=line.split("|")[1].strip()
        if key in counts:
            lines[i]=line+f" {counts[key]} |"
s="\n".join(lines)+"\n"
s=s.replace("Restore the baseline","18. [Five additional contributor rosters](018_partial_rosters.md), migration `sql/data/231_metadata_partial_rosters.sql`. 36 links, 12 new identities; resolved Szpirglas OCR ambiguity using the separate jury row.\n\nRestore the baseline")
s=s.replace("229 and 230, in that order","229, 230 and 231, in that order")
p.write_text(s)
