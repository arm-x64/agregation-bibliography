from metadata_status import update

update(13, "[Five format-specific digital ISBNs](013_digital_isbn.md), migration `sql/data/226_metadata_digital_isbn.sql`. Corrects the paper ISBN on 963, and adds four eISBNs; leaves all print records intact.",
       isbn=2115, year=1704, edition=2083, publisher=978, blank=42, partial=22,
       advice="Before choosing any ISBN, check the prior explicit media decisions in `data/review/duplicate_edition_holds.md`, per-title test logs, and the original source list identity. Do not select among multiple bindings or e-book formats without sufficient evidence.")
