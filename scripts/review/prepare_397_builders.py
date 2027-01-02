from pathlib import Path
s=Path('scripts/review/build_metadata_396.py').read_text().replace('396','397').replace('395','396').replace('9a8657e02c65eb23a3b59943d8e1f806aaa57ead09568402cb78248b2085b1cf','efda5d005e438d6f501fef05f184ced3c1fde90d23f40039b830df8284c1d931').replace('c2cc4f9586785178bc91dc2c056be9cf36fd205e9d0c6b6aa35312630ec600aa','319267f63b9eac600b24eccbd4b5c0084d4eb4bc7768f5b23b8f2a657f63ef61').replace('[795,1186,444]','[795,1208,444]')
Path('scripts/review/build_metadata_397.py').write_text(s)
s=Path('scripts/review/build_396_sql_tests.py').read_text().replace('396','397').replace('55973','55974').replace('2320-395','2320-396').replace('1134-years','1112-years')
Path('scripts/review/build_397_sql_tests.py').write_text(s)
s=Path('scripts/review/check_date_edition_396_queue.py').read_text().replace('396','397').replace('395','396').replace('9a8657e02c65eb23a3b59943d8e1f806aaa57ead09568402cb78248b2085b1cf','efda5d005e438d6f501fef05f184ced3c1fde90d23f40039b830df8284c1d931').replace('c2cc4f9586785178bc91dc2c056be9cf36fd205e9d0c6b6aa35312630ec600aa','319267f63b9eac600b24eccbd4b5c0084d4eb4bc7768f5b23b8f2a657f63ef61')
Path('scripts/review/check_date_edition_397_queue.py').write_text(s)
