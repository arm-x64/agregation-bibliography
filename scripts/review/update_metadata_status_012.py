from metadata_status import update

update(12, "[Twelve dated print ISBNs](012_dated_isbn.md), migration `sql/data/225_metadata_dated_isbn.sql`. Twelve ISBNs added and one inaccurate publication year corrected; one ISBN collision and two binding ambiguities documented.",
       isbn=2119, year=1704, edition=2083, publisher=978, blank=42, partial=22)
