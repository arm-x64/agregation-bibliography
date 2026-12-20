// Run from the repository root with @electric-sql/pglite on NODE_PATH.
const { PGlite } = require('@electric-sql/pglite');
const { readFileSync } = require('node:fs');
const assert = require('node:assert/strict');

async function test() {
    const db = new PGlite();
    const sql = path => readFileSync('sql/' + path + '.sql', 'utf8');
    await db.exec(sql('01_create_book'));
    await db.exec(sql('05_create_import_staging'));
    await db.exec(sql('06_create_import_book_candidate_view'));
    await db.exec(readFileSync(__dirname + '/newmegamaths_year.sql', 'utf8'));
    // PGlite does not interpret psql directives. Exercise the transaction body.
    const source = sql('data/06_resolve_missing_titles');
    const body = source.slice(source.indexOf('BEGIN;'), source.indexOf('\\if :apply'));
    assert.ok(body.includes('END $$;'));
    async function rejects(setup, message) {
        await assert.rejects(db.exec('BEGIN; ' + setup + body.slice(6)), message);
        await db.exec('ROLLBACK');
    }
    await rejects('', /row 116 is missing/);
    await db.exec('UPDATE book SET publication_year = NULL');
    const extra = `
        WITH batch AS (
            INSERT INTO import_batch (source_filename, batch_status)
            SELECT source_filename, batch_status FROM import_batch WHERE source_filename LIKE '%newmegamaths%'
            RETURNING batch_id
        )`;
    await rejects(extra + `
        UPDATE import_row SET batch_id = batch.batch_id FROM batch WHERE source_row_number = 117;
    `, /row 116 is missing/);
    await rejects(extra + `
        INSERT INTO import_row (batch_id, source_row_number, raw_data, processing_status)
        SELECT batch_id, 117, '{"author":"2022"}', 'REVIEW_REQUIRED' FROM batch;
    `, /Ambiguous year/);
    await db.exec(body + 'ROLLBACK;');
    assert.equal((await db.query('SELECT * FROM book')).rows.length, 1);
    await db.exec(body + 'COMMIT;');
    await rejects('', /Al Fakir.*already handled/);
    const result = await db.query(`
        SELECT publication_year, processing_status, isbn FROM book
        JOIN book_source USING (book_id) JOIN import_row USING (import_row_id)
        ORDER BY source_row_number`);
    assert.deepEqual(result.rows, [
        { publication_year: 2003, processing_status: 'REVIEWED', isbn: '9782729814809' },
        { publication_year: 2022, processing_status: 'IMPORTED', isbn: '9782807339880' },
        { publication_year: 2022, processing_status: 'REVIEWED', isbn: '9782807339880' }
    ]);
    await db.close();
    console.log('Passed conflict, batch, rollback, apply, provenance and rerun checks');
}
test().catch(error => { console.error(error.message); process.exitCode = 1; });
