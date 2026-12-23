from pathlib import Path
p=Path("data/review/metadata/README.md")
s=p.read_text()
counts={"Records":2310,"Blank ISBN":2104,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1704,"Unspecified edition label":2083,"Missing publisher":978,"Blank displayed author":42,"Partial author list":22,"Unresolved author credits":7}
lines=s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i]=line+" After batch 014 |"
    elif line.startswith("|---|"):
        lines[i]=line+"---:|"
    elif line.startswith("| "):
        key=line.split("|")[1].strip()
        if key in counts:
            lines[i]=line+f" {counts[key]} |"
s="\n".join(lines)+"\n"
s=s.replace("Restore the baseline","14. [Eleven dated print ISBNs with source-list checks](014_dated_print.md), migration `sql/data/227_metadata_dated_print.sql`. Guards against online jury references; Demazure digital and Biggs binding ambiguity held.\n\nRestore the baseline")
s=s.replace("225 and 226, in that order","225, 226 and 227, in that order")
p.write_text(s)
