from pathlib import Path
p=Path("data/review/metadata/README.md")
s=p.read_text()
counts={"Records":2310,"Blank ISBN":2131,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1704,"Unspecified edition label":2083,"Missing publisher":978,"Blank displayed author":42,"Partial author list":22,"Unresolved author credits":7}
lines=s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i]=line+" After batch 011 |"
    elif line.startswith("|---|"):
        lines[i]=line+"---:|"
    elif line.startswith("| "):
        key=line.split("|")[1].strip()
        if key in counts:
            lines[i]=line+f" {counts[key]} |"
s="\n".join(lines)+"\n"
s=s.replace("Restore the baseline","11. [Seven further CY print edition identifications](011_cyu_print.md), migration `sql/data/224_metadata_cyu_print.sql`. Seven ISBNs, six years, four publishers, three edition labels; two ISBN collisions documented without merges.\n\nRestore the baseline")
s=s.replace("222 and 223, in that order","222, 223 and 224, in that order")
p.write_text(s)
