"""Fetch print-edition leads from BnF SRU. No database access."""
import concurrent.futures, json, re, subprocess, sys
from pathlib import Path
from urllib.parse import quote
import xml.etree.ElementTree as ET

def lookup(item):
    key, surname, words = item
    query = f'bib.author all "{surname}" and bib.title all "{words}"'
    url = ('https://catalogue.bnf.fr/api/SRU?version=1.2&operation=searchRetrieve&maximumRecords=50&query='
           + quote(query) + '&recordSchema=unimarcxchange')
    res = subprocess.run(['curl','-fsSL','--max-time','14','--retry','1',url],capture_output=True)
    records = []
    try:
        root = ET.fromstring(res.stdout)
        for rec in root.findall('.//{*}recordData'):
            fields = {}
            for f in rec.findall('.//{*}datafield'):
                tag = f.get('tag')
                if tag in ('010','200','205','210','214','215','700','701','702'):
                    fields.setdefault(tag,[]).append(' '.join(t.text or '' for t in f))
            records.append([rec.findtext('../{*}recordIdentifier'),fields])
        for r, ident in zip(records,root.findall('.//{*}recordIdentifier')):
            r[0] = ident.text
        if root.find('.//{*}numberOfRecords') is None:
            raise ValueError('Missing record count')
        return [key,url,records]
    except (ValueError,ET.ParseError) as err:
        return [key,url,[],str(err),res.stderr.decode()[:150]]

def main():
    queries={}
    for line in Path(sys.argv[1]).read_text().splitlines():
        if not re.match(r'^\s*\d+\s*\|\s*\d+\s*\|',line):
            continue
        a,b,title,by,*_ = map(str.strip,line.split('|'))
        name=by.split(';')[0].replace(' et al.','').split()[-1]
        tokens=[w for w in re.findall(r'[^\W\d_]+',title.lower()) if len(w)>3 and w not in ('tome','volume','cours','pour','with','exercices','mathématiques','corrigés','introduction')]
        words=' '.join(tokens[:2]) or title.split('.')[0]
        queries[(name,words)] = [a,name,words]
    with concurrent.futures.ThreadPoolExecutor(3) as pool:
        for record in pool.map(lookup,queries.values()):
            print(json.dumps(record,ensure_ascii=False),flush=True)

if __name__ == '__main__':
    main()
