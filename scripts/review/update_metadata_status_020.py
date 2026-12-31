from pathlib import Path
p=Path("data/review/metadata/README.md")
s=p.read_text()
counts={"Records":2310,"Blank ISBN":2086,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1696,"Unspecified edition label":2083,"Missing publisher":972,"Blank displayed author":42,"Partial author list":10,"Unresolved author credits":7}
lines=s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i]=line+" After batch 020 |"
    elif line.startswith("|---|"):
        lines[i]=line+"---:|"
    elif line.startswith("| "):
        key=line.split("|")[1].strip()
        if key in counts:
            lines[i]=line+f" {counts[key]} |"
s="\n".join(lines)+"\n"
s=s.replace("Restore the baseline","20. [Imprints and unflagged coauthor omissions](020_imprints_and_coauthors.md), migration `sql/data/234_metadata_imprints_and_coauthors.sql`. Five publishers, four years, three credit links and two new author identities; diagnostic for explicit raw fields found no omissions.\n\nRestore the baseline")
s=s.replace("232 and 233, in that order","232, 233 and 234, in that order")
p.write_text(s)
