from pathlib import Path
p=Path("data/review/metadata/README.md")
s=p.read_text()
counts={"Records":2310,"Blank ISBN":2086,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1695,"Unspecified edition label":2082,"Missing publisher":971,"Blank displayed author":42,"Partial author list":9,"Unresolved author credits":7}
lines=s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i]=line+" After batch 021 |"
    elif line.startswith("|---|"):
        lines[i]=line+"---:|"
    elif line.startswith("| "):
        key=line.split("|")[1].strip()
        if key in counts:
            lines[i]=line+f" {counts[key]} |"
s="\n".join(lines)+"\n"
s=s.replace("Restore the baseline","21. [Deschamps–Moulin dated original source](021_deschamps_roster.md), migration `sql/data/235_metadata_deschamps_roster.sql`. Six new links, five authorities, publisher/year/edition, and one partial roster completed. Barreira translator role documented without author change.\n\nRestore the baseline")
s=s.replace("233 and 234, in that order","233, 234 and 235, in that order")
p.write_text(s)
