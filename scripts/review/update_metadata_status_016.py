from pathlib import Path
p=Path("data/review/metadata/README.md")
s=p.read_text()
counts={"Records":2310,"Blank ISBN":2090,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1704,"Unspecified edition label":2083,"Missing publisher":978,"Blank displayed author":42,"Partial author list":22,"Unresolved author credits":7}
lines=s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i]=line+" After batch 016 |"
    elif line.startswith("|---|"):
        lines[i]=line+"---:|"
    elif line.startswith("| "):
        key=line.split("|")[1].strip()
        if key in counts:
            lines[i]=line+f" {counts[key]} |"
s="\n".join(lines)+"\n"
s=s.replace("Restore the baseline","16. [Seven more dated print ISBNs](016_dated_print.md), migration `sql/data/229_metadata_dated_print.sql`. Foata edition and Zygmund publisher clarified; Katznelson binding and Jacobson I date held.\n\nRestore the baseline")
s=s.replace("227 and 228, in that order","227, 228 and 229, in that order")
p.write_text(s)
