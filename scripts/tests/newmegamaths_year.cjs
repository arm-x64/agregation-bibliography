// Run from the repository root with @electric-sql/pglite on NODE_PATH.
const { PGlite } = require('@electric-sql/pglite');
const { readFileSync } = require('node:fs');
const assert = require('node:assert/strict');

async function test() {
    const db = new PGlite();
    const sql = path => readFileSync('sql/' + path + '.sql', 'utf8');
    await db.exec(sql('01_create_book'));
    await db.exec(sql('05_create_import_staging'));
    await db.exec(`
        INSERT INTO import_batch (source_filename)
        VALUES ('sites.google.com__view__newmegamaths__agregation.csv');
        INSERT INTO import_row (batch_id, source_row_number, raw_data, processing_status)
        SELECT batch_id, 116, '{}'::jsonb, 'IMPORTED' FROM import_batch
        UNION ALL SELECT batch_id, 117, '{"author":"2022"}', 'REVIEW_REQUIRED' FROM import_batch;
        INSERT INTO book (authors, title, publication_year)
        VALUES ('J.-E. Rombaldi; O. Rodot',
                'Formulaire de maths : avec résumés de cours : Licence, prépas, CAPES', 2019);
        INSERT INTO book_source SELECT book_id, import_row_id FROM book CROSS JOIN import_row
        WHERE source_row_number = 116;
    `);
    const fix = readFileSync(__dirname + '/newmegamaths_year.sql', 'utf8');
    await assert.rejects(db.exec(fix), { code: 'P0002' });
    await db.exec('UPDATE book SET publication_year = NULL');
    await db.exec(fix);
    await db.exec(fix);
    const result = await db.query(`
        SELECT publication_year, processing_status FROM book
        JOIN book_source USING (book_id) JOIN import_row USING (import_row_id)
        ORDER BY source_row_number`);
    assert.deepEqual(result.rows, [
        { publication_year: 2022, processing_status: 'IMPORTED' },
        { publication_year: 2022, processing_status: 'REVIEWED' }
    ]);
    await db.close();
    console.log('Passed conflict guard, year, provenance, status and rerun checks');
}
test().catch(error => { console.error(error.message); process.exitCode = 1; });
