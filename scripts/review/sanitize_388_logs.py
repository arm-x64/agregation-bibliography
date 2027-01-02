from pathlib import Path
import re
for name in ['388_publisher_authority.txt','388_publisher_extra.txt']:
    p=Path('logs/metadata')/name
    data=p.read_text()
    raw=Path('..')/(name+'.raw')
    raw.write_text(data)
    lines=[]
    for line in data.splitlines():
        # Keep headings and public bibliographic snippets. Drop unrelated scripts or personal/contact details.
        if re.search(r'(?i)@gmail\.com|\b[\w.+-]+@[\w.-]+\.[a-z]{2,}\b|NewsletterPro|\bfunction\b|\bjavascript\b|translation":|topicPageLanguageFilter|prefetch|published.*bookAvailable|Copyright ©|Mentions légales|Adobe DRM|download.*token',line): continue
        if line.startswith(('---','ERROR')) or re.match(r'^\d+ https://',line) or re.search(r'(?i)parution|datePublished|date de publication|edition:?\s*[1-9]|édition\s*[:]|published (?:Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)|ISBN|EAN|Copyright [12]\d{3}|Publication\s*:',line): lines.append(line)
    p.write_text('\n'.join(lines)+'\n')
    print(name,len(data.splitlines()),'->',len(lines))
