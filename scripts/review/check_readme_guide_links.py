from hashlib import sha256
from pathlib import Path
import re
from urllib.parse import unquote

root = Path(__file__).resolve().parents[2]
files = [root / 'README.md', root / 'docs/catalogue_guide.md', root / 'logs/README.md']
steps = [next((root / 'docs').glob(f'{step}_*.md')) for step in range(321, 325)]
link = re.compile(r'\]\(([^\s)]+)\)')
count = 0
for file in files + steps:
    for value in link.findall(file.read_text(encoding='utf-8')):
        if '://' in value or value.startswith('mailto:'):
            continue
        path, _, anchor = value.partition('#')
        target = (file.parent / unquote(path)).resolve() if path else file
        assert target.exists(), (str(file), value)
        if anchor and target.suffix == '.md':
            headers = re.findall(r'^#{1,6}\s+(.+)$', target.read_text(encoding='utf-8'), re.M)
            slugs = [re.sub(r'[^\w\- ]', '', h.lower()).replace(' ', '-') for h in headers]
            assert anchor in slugs, (str(file), value, slugs)
        count += 1
    print(f'{file.relative_to(root)}: all local links resolve')
for p in steps:
    assert 'catalogue_guide.md#restore-step-320-for-replay' in p.read_text(encoding='utf-8')

def restore_block(file):
    blocks = re.findall(r'```bash\n(.*?)```', file.read_text(encoding='utf-8'), re.S)
    block, = [b for b in blocks if 'pg_restore --single-transaction --no-owner --no-acl' in b]
    return block

# Pin the original step 320 commands from d731386 even in a shallow checkout.
original = restore_block(files[1])
assert sha256(original.encode()).hexdigest() == '288a133c44d8cc8ccbb6e320beccddc985e2971ab4b23689aaafc2d2b3dd0c26'
assert restore_block(files[0]) == original.replace('320', '324')
print(f'{count} local links, four replay anchors and both restore procedures verified.')
