from pathlib import Path
src=Path('scripts/review/build_metadata_394.py').read_text()
s=src.replace('394','395').replace('393','394').replace('bc99dad9cbc9d2b3029ebde81bb13f3703f662149f773bc48360504fa90bec2e','7cbb515d84ff6eacc57da7fec3fb1558051d16a509f704b284f3cc06e7153a8f').replace('1fb1bdbe2fc4324663ef8375aaea0f8b97afb36e8366ab9e720189013db88adf','7ae94e2c382aee32aa835174bd62c246dad8fa964038288fdd9169e8c25ddad1').replace('[795,1157,443]','[795,1169,444]').replace("assert b[field] is None and q['status']=='A_REVOIR'","assert b[field] is None and (q['status']=='A_REVOIR' or (i in {545,574} and field=='publication_year' and q['status']=='HOLD_DATE' and r['status']=='AJOUT_395'))")
Path('scripts/review/build_metadata_395.py').write_text(s)
s=Path('scripts/review/build_394_sql_tests.py').read_text().replace('394','395').replace('55971','55972').replace('2320-393','2320-394').replace('1163-years','1151-years').replace('1877-eds','1876-eds')
Path('scripts/review/build_395_sql_tests.py').write_text(s)
