from pathlib import Path
p=Path("data/review/metadata/README.md")
s=p.read_text()
counts={"Records":2310,"Blank ISBN":2119,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1704,"Unspecified edition label":2083,"Missing publisher":978,"Blank displayed author":42,"Partial author list":22,"Unresolved author credits":7}
lines=s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i]=line+" After batch 012 |"
    elif line.startswith("|---|"):
        lines[i]=line+"---:|"
    elif line.startswith("| "):
        key=line.split("|")[1].strip()
        if key in counts:
            lines[i]=line+f" {counts[key]} |"
s="\n".join(lines)+"\n"
s=s.replace("Restore the baseline","12. [Twelve dated print ISBNs](012_dated_isbn.md), migration `sql/data/225_metadata_dated_isbn.sql`. Twelve ISBNs added and one inaccurate publication year corrected; one ISBN collision and two binding ambiguities documented.\n\nRestore the baseline")
s=s.replace("223 and 224, in that order","223, 224 and 225, in that order")
p.write_text(s)
