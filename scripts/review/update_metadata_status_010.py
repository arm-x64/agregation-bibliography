from pathlib import Path
p = Path("data/review/metadata/README.md")
s = p.read_text()
counts = {"Records":2310,"Blank ISBN":2138,"Non-empty ISBN failing format/checksum":0,"Missing publication year":1710,"Unspecified edition label":2086,"Missing publisher":982,"Blank displayed author":42,"Partial author list":22,"Unresolved author credits":7}
lines = s.splitlines()
for i,line in enumerate(lines):
    if line.startswith("| Metric |"):
        lines[i] = line + " After batch 010 |"
    elif line.startswith("|---|"):
        lines[i] = line + "---:|"
    elif line.startswith("| "):
        key = line.split("|")[1].strip()
        if key in counts:
            lines[i] = line + f" {counts[key]} |"
s = "\n".join(lines)+"\n"
s=s.replace("Restore the baseline", "10. [Eight CY print edition identifications](010_cyu_print.md), migration `sql/data/223_metadata_cyu_print.sql`. Eight ISBNs, seven years, four publishers and two edition labels; authors and source/inventory data unchanged.\n\nRestore the baseline")
s=s.replace("221 and 222, in that order","221, 222 and 223, in that order")
p.write_text(s)
