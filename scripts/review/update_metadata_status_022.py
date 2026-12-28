from pathlib import Path
p=Path("data/review/metadata/README.md")
s=p.read_text()
counts={"Records":2310,"Blank ISBN":2084,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1690,"Unspecified edition label":2081,"Missing publisher":966,"Blank displayed author":42,"Partial author list":9,"Unresolved author credits":7}
lines=s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i]=line+" After batch 022 |"
    elif line.startswith("|---|"):
        lines[i]=line+"---:|"
    elif line.startswith("| "):
        key=line.split("|")[1].strip()
        if key in counts:
            lines[i]=line+f" {counts[key]} |"
s="\n".join(lines)+"\n"
s=s.replace("Restore the baseline","22. [Dates in titles and overlooked imprints](022_dated_titles.md), migration `sql/data/236_metadata_dated_titles.sql`. Five publishers, five years, two ISBNs, one edition and one credit; French raw-field audit and dated-title holds.\n\nRestore the baseline")
s=s.replace("234 and 235, in that order","234, 235 and 236, in that order")
p.write_text(s)
