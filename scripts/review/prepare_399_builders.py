from pathlib import Path
s=Path('scripts/review/build_metadata_397.py').read_text().replace('397','399').replace('396','398').replace('efda5d005e438d6f501fef05f184ced3c1fde90d23f40039b830df8284c1d931','b53c75aec390134180b84962b80a5fb5bba22b67fa9ab0c3ec96598140a36f98').replace('319267f63b9eac600b24eccbd4b5c0084d4eb4bc7768f5b23b8f2a657f63ef61','6dde41d944e4e4e7d2912720d03133c7e63ba1d89037084d726c723959840357').replace('[795,1208,444]','[796,1229,455]')
Path('scripts/review/build_metadata_399.py').write_text(s)
s=Path('scripts/review/build_397_sql_tests.py').read_text().replace('397','399').replace('55974','55976').replace('2320-396','2320-398').replace('1112-years','1091-years').replace('1876-eds','1865-eds')
s=s.replace(".replace('publication_year IS NULL) <> 1328'",".replace('isbn IS NULL) <> 1525','isbn IS NULL) <> 1524').replace('publication_year IS NULL) <> 1328'")
Path('scripts/review/build_399_sql_tests.py').write_text(s)
s=Path('scripts/review/check_date_edition_397_queue.py').read_text().replace('397','399').replace('396','398').replace('efda5d005e438d6f501fef05f184ced3c1fde90d23f40039b830df8284c1d931','b53c75aec390134180b84962b80a5fb5bba22b67fa9ab0c3ec96598140a36f98').replace('319267f63b9eac600b24eccbd4b5c0084d4eb4bc7768f5b23b8f2a657f63ef61','6dde41d944e4e4e7d2912720d03133c7e63ba1d89037084d726c723959840357')
Path('scripts/review/check_date_edition_399_queue.py').write_text(s)
