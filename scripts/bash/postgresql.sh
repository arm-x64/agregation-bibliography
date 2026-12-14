# #!/bin/bash

# psql -d postgres -U postgres

# $env:DATABASE_URL = "postgresql://postgres:<redacted>@localhost:5432/agregation-bibliography"

# uv run python scripts/python/import_csv.py data/original/csv/bibliographie_agregation_2026.csv --description "Agrégation bibliography 2026"
# Rows imported: 449
# Batch ID: 34eb7e3d-211b-486a-8a96-468e9ce711ef

# uv run python scripts/python/import_csv.py .\data\original\csv\bibliography_agregation_online_2026.csv --description "Agrégation bibliography online 2026"
# Rows imported: 36
# Batch ID: 50dbb316-1d83-4794-9d28-c0ab1bc00a48

# uv run python scripts/python/import_csv.py .\data\original\csv\agreg_maths_books.csv --description "agreg-maths.fr bibliography 2026"                     
# CSV import completed successfully.
# File: agreg_maths_books.csv
# Rows imported: 444
# Batch ID: 849bad26-caee-4e29-ab7b-2f17645a8ef4

# uv run python scripts/python/import_csv.py .\data\original\csv\agreg_skyhost_eu_bibliographie.csv --description "agreg.skyhost.eu bibliography 2026"
# CSV import completed successfully.
# File: agreg_skyhost_eu_bibliographie.csv
# Rows imported: 30
# Batch ID: bbd3d372-62a1-4425-a73f-378416e1e8c1