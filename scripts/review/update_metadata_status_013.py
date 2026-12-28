from pathlib import Path
p=Path("data/review/metadata/README.md")
s=p.read_text()
counts={"Records":2310,"Blank ISBN":2115,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1704,"Unspecified edition label":2083,"Missing publisher":978,"Blank displayed author":42,"Partial author list":22,"Unresolved author credits":7}
lines=s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i]=line+" After batch 013 |"
    elif line.startswith("|---|"):
        lines[i]=line+"---:|"
    elif line.startswith("| "):
        key=line.split("|")[1].strip()
        if key in counts:
            lines[i]=line+f" {counts[key]} |"
s="\n".join(lines)+"\n"
s=s.replace("Restore the baseline","13. [Five format-specific digital ISBNs](013_digital_isbn.md), migration `sql/data/226_metadata_digital_isbn.sql`. Corrects the paper ISBN on 963, and adds four eISBNs; leaves all print records intact.\n\nRestore the baseline")
s=s.replace("224 and 225, in that order","224, 225 and 226, in that order")
s=s.replace("Prioritize the remaining dated edition candidates","Before choosing any ISBN, check the prior explicit media decisions in `data/review/duplicate_edition_holds.md`, per-title test logs, and the original source list identity. Do not select among multiple bindings or e-book formats without sufficient evidence. Prioritize the remaining dated edition candidates")
p.write_text(s)
