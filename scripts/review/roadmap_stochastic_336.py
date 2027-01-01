"""List resolved arrows for probability, statistics and stochastic processes."""
from roadmap import load_cells, short, label
cells = load_cells()
keywords = ('probability', 'statistics', 'stochastic', 'markov', 'martingale', 'brownian')
for key, cell in cells.items():
    if cell.get('edge') != '1' or cell.get('source') not in cells or cell.get('target') not in cells:
        continue
    a, b = [cells[cell.get(x)] for x in ('source', 'target')]
    if any(any(word in label(node).casefold() for word in keywords) for node in (a, b)):
        print(short(key), short(a.get('id')), label(a), '→', short(b.get('id')), label(b))
        for node in (a,b):
            if 'swimlane' in node.get('style',''):
                for child in cells.values():
                    if child.get('parent')==node.get('id') and child.get('vertex')=='1':
                        print('  ',short(child.get('id')),label(child))
