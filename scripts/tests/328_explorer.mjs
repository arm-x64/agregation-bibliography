// Optional integration test against the pinned neighbouring explorer checkout.
import { readFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';
import assert from 'node:assert/strict';
const [client, output] = process.argv.slice(2);
const { model } = await import(pathToFileURL(client + '/model.mjs'));
const snapshot = JSON.parse(readFileSync(client + '/catalogue.json', 'utf8'));
const baseline = model(snapshot);
const current = model({...snapshot, ...JSON.parse(readFileSync(output, 'utf8'))});
const expected = new Map([
  [453,['analyse']], [526,['analyse','numerique','optimisation']], [529,['combinatoire']],
  [756,['algebre']], [1030,['statistiques']], [1064,['algebre']], [1078,['analyse','integration']],
  [1629,['analyse']], [1693,['analyse']], [1695,['probabilites']], [2412,['nombres']],
  [3007,['analyse']], [3089,['algebre']]
]);
assert.equal(current.books.size, 2316);
assert.equal(baseline.search('', '__none__').length, 1655);
assert.equal(current.search('', '__none__').length, 1642);
assert.equal(current.links.size, 28);
assert.equal(current.search('', '__none__', true).length, 0);
for (const [id, b] of current.books) {
  const prior = baseline.books.get(id);
  assert.deepEqual({...b, subject: prior.subject}, prior);
  if (!expected.has(id)) {
    assert.equal(b.subject, prior.subject);
    continue;
  }
  assert.equal(prior.subject, null);
  assert(current.search('', b.subject, true).some(x => x.book_id === id));
  const keys = [...current.domains].filter(([,ids]) => ids.has(id)).map(([key]) => key);
  assert.deepEqual(keys.sort(), expected.get(id).sort());
}
for (const [name, ids] of current.domains) {
  console.log(name, baseline.domains.get(name).size, '->', ids.size);
}
console.log('labels', baseline.subjects.size, '->', current.subjects.size);
console.log('Linked books outside broad filters:',
  [...current.links].filter(id => ![...current.domains.values()].some(ids => ids.has(id))));
