from pathlib import Path
p=Path("data/review/metadata/README.md")
s=p.read_text()
counts={"Records":2310,"Blank ISBN":2086,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1700,"Unspecified edition label":2083,"Missing publisher":977,"Blank displayed author":42,"Partial author list":10,"Unresolved author credits":7}
lines=s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i]=line+" After batch 019 |"
    elif line.startswith("|---|"):
        lines[i]=line+"---:|"
    elif line.startswith("| "):
        key=line.split("|")[1].strip()
        if key in counts:
            lines[i]=line+f" {counts[key]} |"
s="\n".join(lines)+"\n"
s=s.replace("Restore the baseline","19. [Albert roster and four print records](019_albert_and_print.md), migrations `sql/data/232_metadata_albert_roster.sql` then `sql/data/233_metadata_print_identifiers.sql`. Five links, one identity, four ISBNs and years; Risler–Boyer mixed format held.\n\nRestore the baseline")
s=s.replace("230 and 231, in that order","230, 231, 232 and 233, in that order")
p.write_text(s)
