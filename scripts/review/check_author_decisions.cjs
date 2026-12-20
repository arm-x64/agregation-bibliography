// Run from the repository root. Read-only. Accept a subset during review.
const fs = require('node:fs');
const dir = 'data/review/authors/';
const rows = file => fs.readFileSync(dir + file + '.tsv', 'utf8').trimEnd()
    .split(/\r?\n/).map(x => x.split('\t'));
const base = new Map(rows('baseline').slice(1).map(([id,...rest]) => [id,rest]));
const words = s => s.normalize('NFD').replace(/\p{M}/gu,'').toLowerCase()
    .replaceAll('œ','oe').match(/\p{L}+/gu) || [];
const names = new Map(), aliases = new Map(), seen = new Set();
function add(map, key, value, id) {
    if (!map.has(key)) map.set(key, new Map());
    const group = map.get(key);
    if (!group.has(value)) group.set(value, id);
}
let changed = 0, missing = 0, held = 0;
const batches = process.argv.slice(2);
for (const batch of batches.length ? batches : ['00','01','02','03','04','05','06']) {
    for (const [id, credit, evidence, ...extra] of rows(batch)) {
        if (seen.has(id) || !base.has(id) || !credit || !evidence || extra.length)
            throw Error('Bad or duplicate decision: '+id);
        seen.add(id);
        const [before,title] = base.get(id);
        if (credit === '?') { before ? held++ : missing++; continue; }
        if (credit !== before) changed++;
        const reasons = new Set();
        const old = words(before);
        const fresh = words(credit);
        const people = credit.split('; ');
        if (!before) reasons.add('blank');
        if (before.split(/;| & | et /).length > people.length) reasons.add('count');
        for (const who of people) {
            if (!/^\p{Lu}[^;]* [\p{Lu}’' -]+$/u.test(who)) reasons.add('format');
            const last = who.split(' ').pop();
            const tokens = words(last);
            if (!tokens.some(x => old.includes(x))) reasons.add('surname');
            add(names, tokens.join(''), who, id);
        }
        for (const w of old) {
            if (w.length > 2 && !fresh.includes(w) && !['and','avec','dir','des','par'].includes(w))
                reasons.add('lost-word');
            if (w.length === 1 && !fresh.some(x => x.startsWith(w))) reasons.add('initial');
        }
        add(aliases, words(before).join(' '), credit, id);
        if (reasons.size) console.log([...reasons].join(','), id, before,'=>',credit,'|',title);
    }
}
for (const [kind,map] of [['alias',aliases],['surname',names]]) {
    for (const [key,group] of map) {
        if (group.size>1) console.log(kind,key,[...group].map(([n,id])=>id+' '+n).join(' / '));
    }
}
console.log('Total',base.size,'reviewed',seen.size,'changed',changed,'held',held,'blank',missing);
if (!batches.length && seen.size !== base.size) {
    console.error('Missing:',[...base.keys()].filter(x => !seen.has(x)).join(','));
    process.exitCode = 1;
}
