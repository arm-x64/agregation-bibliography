from pathlib import Path
import re
import subprocess
from urllib.parse import unquote

root = Path(__file__).resolve().parents[2]
files = [root / 'README.md', root / 'docs/catalogue_guide.md']
link = re.compile(r'\]\(([^\s)]+)\)')
count = 0
for file in files:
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
# Ensure links from the step guides to README's restore anchor were retained.
for step in range(321, 325):
    p = next((root / 'docs').glob(f'{step}_*.md'))
    assert '../README.md#restore-the-enriched-catalogue' in p.read_text(encoding='utf-8')
assert '## Restore the enriched catalogue' in files[0].read_text(encoding='utf-8')
old = subprocess.check_output(['git', 'show', 'd731386e395bb9b131558f28c2bbb95a5d74c7a4:README.md'], cwd=root).decode('utf-8')
new = files[0].read_text(encoding='utf-8')
assert new.count('pg_restore --single-transaction --no-owner --no-acl') == 1
old_block = old.split('```bash\n',1)[1].split('```',1)[0]
new_block = new.split('```bash\n',1)[1].split('```',1)[0]
assert old_block == new_block, 'Restore commands changed'
print(f'{count} local links, four inbound restore anchors and unchanged restore commands verified.')
print(f'Word count: {len(old.split())} -> {len(new.split())}')
