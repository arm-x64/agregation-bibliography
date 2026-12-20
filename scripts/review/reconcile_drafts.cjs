// Merge independently reviewed, disjoint ID ranges, giving prior decisions priority.
const fs = require('node:fs');
const dir = 'data/review/authors/';
const rows = path => fs.readFileSync(path,'utf8').trimEnd().split(/\r?\n/);
const prior = new Set(['00','01'].flatMap(n => rows(dir+n+'.tsv')).map(x=>x.split('\t')[0]));
const result = [];
for (const path of process.argv.slice(2)) {
    for (const row of rows(path)) {
        const [id] = row.split('\t');
        if (!prior.has(id)) result.push(row);
    }
}
fs.writeFileSync(dir+'02.tsv',result.join('\n')+'\n',{flag:'wx'});
console.log(result.length,'remaining decisions');
