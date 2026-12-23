from pathlib import Path
p=Path("data/review/metadata/README.md")
s=p.read_text()
counts={"Records":2310,"Blank ISBN":2097,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1704,"Unspecified edition label":2083,"Missing publisher":978,"Blank displayed author":42,"Partial author list":22,"Unresolved author credits":7}
lines=s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i]=line+" After batch 015 |"
    elif line.startswith("|---|"):
        lines[i]=line+"---:|"
    elif line.startswith("| "):
        key=line.split("|")[1].strip()
        if key in counts:
            lines[i]=line+f" {counts[key]} |"
s="\n".join(lines)+"\n"
s=s.replace("Restore the baseline","15. [Seven dated print ISBNs and corrected imprint](015_dated_print.md), migration `sql/data/228_metadata_dated_print.sql`. Gourdon collision and Allaire shared ISBN held.\n\nRestore the baseline")
s=s.replace("226 and 227, in that order","226, 227 and 228, in that order")
p.write_text(s)
