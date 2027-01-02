from pathlib import Path
s=Path('scripts/review/build_metadata_397.py').read_text().replace('397','398').replace('396','397').replace('efda5d005e438d6f501fef05f184ced3c1fde90d23f40039b830df8284c1d931','b035821689b247cf61d599634222942221668dd3885a8b7e11585e12f2dd9c87').replace('319267f63b9eac600b24eccbd4b5c0084d4eb4bc7768f5b23b8f2a657f63ef61','658676d883ed07a821f7cf7a9a043110e462aceb77d4ed7c08e5fcb3f31b5035').replace('[795,1208,444]','[795,1226,444]')
Path('scripts/review/build_metadata_398.py').write_text(s)
s=Path('scripts/review/build_397_sql_tests.py').read_text().replace('397','398').replace('55974','55975').replace('2320-396','2320-397').replace('1112-years','1094-years')
Path('scripts/review/build_398_sql_tests.py').write_text(s)
s=Path('scripts/review/check_date_edition_397_queue.py').read_text().replace('397','398').replace('396','397').replace('efda5d005e438d6f501fef05f184ced3c1fde90d23f40039b830df8284c1d931','b035821689b247cf61d599634222942221668dd3885a8b7e11585e12f2dd9c87').replace('319267f63b9eac600b24eccbd4b5c0084d4eb4bc7768f5b23b8f2a657f63ef61','658676d883ed07a821f7cf7a9a043110e462aceb77d4ed7c08e5fcb3f31b5035')
Path('scripts/review/check_date_edition_398_queue.py').write_text(s)
