import json
b={x['book_id']:x for x in json.load(open('../catalogue412-root.json'))['books']};
for i in [565,1250,673,674,2701,2702,1226,1367,1777,1985,1097]:print(b[i])
