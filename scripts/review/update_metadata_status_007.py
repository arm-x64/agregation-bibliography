from metadata_status import update

update(7, "[Complete partial credit lists and correct a mistaken name](007_full_author_lists.md), migration `sql/data/220_metadata_full_author_lists.sql`. Three blank and six partial author lists, one wrong first name corrected, three publishers, eight years, one edition and three ISBNs.",
       isbn=2146, year=1717, edition=2088, publisher=986, blank=42, partial=27)
