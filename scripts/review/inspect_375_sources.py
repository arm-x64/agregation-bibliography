import json,csv,sys,re,collections
from pathlib import Path
c=json.loads(Path(sys.argv[1]).read_text())
print(type(c['sources']), str(c['sources'])[:800])
