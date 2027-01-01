"""Read-only, targeted source citation audit of candidate metadata."""
import csv,json,sys,hashlib
from pathlib import Path
RAW=Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(RAW).hexdigest()=="95de4541d91c66a848f67d0229ad5534f59e6ca686b1d351a19fa2763fb3565c"
data=json.loads(RAW)
ids=set(map(int,sys.argv[2:]))
cache={}
for s in data["sources"]:
    if s["book_id"] not in ids: continue
    f=s["source_filename"]
    if f not in cache:
        with (Path("data/csv")/f).open(encoding="utf-8-sig",newline="") as src:
            cache[f]=list(csv.DictReader(src,delimiter=";" if f=="agreg.org__data__uploads__rapports__rapport_2026.csv" else ","))
    print(s["book_id"],f,s["row"],json.dumps(cache[f][s["row"]-1],ensure_ascii=False))
