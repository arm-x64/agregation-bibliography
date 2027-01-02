from pathlib import Path
src=Path('scripts/review/build_metadata_395.py').read_text()
s=src.replace('395','396').replace('394','395').replace('7cbb515d84ff6eacc57da7fec3fb1558051d16a509f704b284f3cc06e7153a8f','9a8657e02c65eb23a3b59943d8e1f806aaa57ead09568402cb78248b2085b1cf').replace('7ae94e2c382aee32aa835174bd62c246dad8fa964038288fdd9169e8c25ddad1','c2cc4f9586785178bc91dc2c056be9cf36fd205e9d0c6b6aa35312630ec600aa').replace('[795,1169,444]','[795,1186,444]').replace("assert b[field] is None and (q['status']=='A_REVOIR' or (i in {545,574} and field=='publication_year' and q['status']=='HOLD_DATE' and r['status']=='AJOUT_396'))","assert b[field] is None and q['status']=='A_REVOIR'")
Path('scripts/review/build_metadata_396.py').write_text(s)
s=Path('scripts/review/build_395_sql_tests.py').read_text().replace('395','396').replace('55972','55973').replace('2320-394','2320-395').replace('1151-years','1134-years')
Path('scripts/review/build_396_sql_tests.py').write_text(s)
