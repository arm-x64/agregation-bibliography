from pathlib import Path
import subprocess
p=next(Path('data/original/pdf').glob('*Naereen*'))
for l in subprocess.check_output(['pdfinfo','-url',str(p)],text=True,errors='replace').splitlines():
 if '9782340035270' in l:print(l)
