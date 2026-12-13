# Database Design — Agrégation Bibliography

## 1. Project Overview

The purpose of this database is to catalogue books and editions relevant to the French *agrégation*, record relationships between books, and analyse those relationships to help determine an efficient study sequence.

The database should support:

- A structured catalogue of intellectual works and their editions.
- Bibliographic information, including authors, publishers, publication dates and ISBNs.
- Management of physical copies.
- Classification by subject and topic.
- Manually curated prerequisite relationships between editions.
- Analysis of the dependency graph to identify important starting points and possible study sequences.
- Import of bibliographic information from several existing CSV files.

The database will use **PostgreSQL**.

---

## 2. Core Design Principles

### 2.1 Separate works from editions

A `WORK` represents an intellectual work, independently of a particular publication.

An `EDITION` represents a specific bibliographic edition of that work.

For example, one mathematical textbook may have several editions. Each edition is a separate database record.

This distinction is important because:

- Different editions may contain different material.
- One edition may depend on another edition of the same work.
- Bibliographic information belongs to a specific edition.
- Physical copies correspond to editions, not abstract works.

### 2.2 Editions are the central unit

The dependency graph operates at the **edition level**, not the work level.

This allows relationships such as:

- Edition B requires Edition A.
- Edition C is recommended before Edition B.
- A later edition depends on an earlier edition of the same work.

### 2.3 Manual dependency curation

Dependencies will be entered and maintained manually.

The database will store the relationships and provide the structure needed to analyse them. It will not automatically infer prerequisites from book titles or bibliographic metadata.

### 2.4 Preserve imported data

The original CSV data should be preserved during import.

Records from different sources should not be automatically merged based only on their titles. Matching and deduplication should be handled carefully.

---

## 3. Conceptual Data Model (MCD)

The principal entities are:

- `WORK`
- `EDITION`
- `PHYSICAL_COPY`
- `AUTHOR`
- `PUBLISHER`
- `SUBJECT`
- `DEPENDENCY`

Two junction tables implement many-to-many relationships:

- `EDITION_AUTHOR`
- `EDITION_SUBJECT`

### 3.1 Entity relationships

| Relationship | Cardinality | Explanation |
|---|---|---|
| WORK — EDITION | 1 to 0..N | A work can have several editions. An edition may temporarily have no identified work. |
| EDITION — PHYSICAL_COPY | 1 to 0..N | An edition can have several physical copies. Each copy belongs to exactly one edition. |
| AUTHOR — EDITION | N to N | An edition can have several authors; an author can contribute to several editions. |
| PUBLISHER — EDITION | 1 to 0..N | A publisher can publish many editions. An edition may have an unknown publisher. |
| SUBJECT — EDITION | N to N | An edition can cover several subjects; a subject can classify several editions. |
| SUBJECT — SUBJECT | 1 to 0..N | A subject can have child subjects, creating a hierarchy. |
| EDITION — EDITION | N to N | Editions can have prerequisite relationships with other editions. |

### 3.2 Dependency direction

The dependency graph is directed.

The convention is:

**A → B means that A depends on B.**

Therefore, B is a prerequisite for A.

For example:

`Advanced Analysis → Real Analysis`

This means that Real Analysis should be studied before Advanced Analysis.

The graph must be a **directed acyclic graph (DAG)**. Cycles are not permitted.

---

## 4. Logical Data Model (MLD)

All primary keys use generated UUIDs.

ISBNs are stored as text and are not primary keys. They are not assumed to be unique, since records may have missing, incorrect, or multiple ISBN values.

### 4.1 WORK

Represents an intellectual work independently of its editions.

| Column | Type | Constraints | Description |
|---|---|---|---|
| work_id | UUID | PK | Unique work identifier |
| canonical_title | VARCHAR(500) | NOT NULL | Preferred title |
| description | TEXT | | Description of the work |
| notes | TEXT | | Additional notes |

A work can have zero or more editions.

### 4.2 EDITION

Represents a specific bibliographic edition.

| Column | Type | Constraints | Description |
|---|---|---|---|
| edition_id | UUID | PK | Unique edition identifier |
| work_id | UUID | FK, nullable | Associated intellectual work |
| title | VARCHAR(500) | NOT NULL | Edition title |
| subtitle | VARCHAR(500) | | Subtitle |
| edition_number | VARCHAR(100) | | Edition designation |
| publication_year | INTEGER | CHECK > 0 or NULL | Publication year |
| isbn | VARCHAR(20) | | ISBN, stored as text |
| publisher_id | UUID | FK, nullable | Publisher |
| language | VARCHAR(10) | | Language code |
| volume | VARCHAR(100) | | Volume information |
| notes | TEXT | | Additional notes |

Important decisions:

- `work_id` is nullable because an edition may be imported before its underlying work has been identified.
- `publisher_id` is nullable because the publisher may be unknown.
- ISBN is not unique and is not used as a primary key.
- Two editions of the same work are allowed to depend on one another.

### 4.3 AUTHOR

Represents an author or contributor.

| Column | Type | Constraints | Description |
|---|---|---|---|
| author_id | UUID | PK | Unique author identifier |
| display_name | VARCHAR(300) | NOT NULL | Author's bibliographic name |

The initial design deliberately uses one display-name field rather than separate first-name and last-name fields. Bibliographic names can be complex, and this avoids imposing an unreliable structure.

### 4.4 EDITION_AUTHOR

Junction table connecting editions and authors.

| Column | Type | Constraints | Description |
|---|---|---|---|
| edition_id | UUID | PK, FK | Edition |
| author_id | UUID | PK, FK | Author |
| author_order | INTEGER | NOT NULL, DEFAULT 1 | Position in the author list |

The composite primary key prevents the same author from being associated with the same edition more than once.

`author_order` preserves the order in which authors appear in the bibliographic reference.

### 4.5 PUBLISHER

Represents a publishing house.

| Column | Type | Constraints | Description |
|---|---|---|---|
| publisher_id | UUID | PK | Unique publisher identifier |
| name | VARCHAR(300) | NOT NULL | Publisher name |

Publisher names should not be assumed to be globally unique without a later data-cleaning decision. Variations in spelling and publisher naming conventions may occur in the imported data.

### 4.6 PHYSICAL_COPY

Represents an actual physical copy of an edition.

| Column | Type | Constraints | Description |
|---|---|---|---|
| copy_id | UUID | PK | Unique physical copy identifier |
| edition_id | UUID | FK, NOT NULL | Edition represented by the copy |
| acquisition_date | DATE | | Date acquired |
| acquisition_price | NUMERIC(10,2) | | Purchase price |
| condition | VARCHAR(100) | | Physical condition |
| location | VARCHAR(200) | | Storage location |
| status | VARCHAR(100) | | Current status |
| notes | TEXT | | Additional notes |

An edition can have zero or more physical copies.

Each physical copy must belong to exactly one edition.

Bibliographic information such as ISBN, publisher and publication year belongs to `EDITION`, not `PHYSICAL_COPY`.

### 4.7 SUBJECT

Represents a subject, topic or field of knowledge.

| Column | Type | Constraints | Description |
|---|---|---|---|
| subject_id | UUID | PK | Unique subject identifier |
| name | VARCHAR(300) | NOT NULL | Subject name |
| parent_subject_id | UUID | FK, nullable | Parent subject |

The optional self-referencing foreign key allows hierarchical classification.

For example:

- Mathematics
  - Algebra
    - Linear Algebra
    - Group Theory
  - Analysis
    - Real Analysis
    - Complex Analysis

A subject without a parent is a top-level subject.

### 4.8 EDITION_SUBJECT

Junction table connecting editions and subjects.

| Column | Type | Constraints | Description |
|---|---|---|---|
| edition_id | UUID | PK, FK | Edition |
| subject_id | UUID | PK, FK | Subject |

An edition can be classified under multiple subjects, and a subject can be associated with multiple editions.

### 4.9 DEPENDENCY

Represents a prerequisite relationship between two editions.

| Column | Type | Constraints | Description |
|---|---|---|---|
| dependency_id | UUID | PK | Unique dependency identifier |
| dependent_edition_id | UUID | FK, NOT NULL | Edition that depends on another |
| prerequisite_edition_id | UUID | FK, NOT NULL | Required or recommended edition |
| dependency_type | VARCHAR(20) | NOT NULL | ESSENTIAL or RECOMMENDED |
| relationship_context | VARCHAR(50) | | Nature of the relationship |
| prerequisite_scope | TEXT | | Specific chapters or concepts required |
| explanation | TEXT | | Reason for the dependency |

#### Dependency types

Two dependency types are defined:

- `ESSENTIAL`: the prerequisite is necessary for understanding the dependent edition.
- `RECOMMENDED`: the prerequisite is useful but not strictly necessary.

#### Relationship contexts

The optional `relationship_context` field can describe the nature of the relationship.

Suggested values:

- `PREVIOUS_EDITION`
- `THEORETICAL_PREREQUISITE`
- `METHODOLOGICAL_PREREQUISITE`
- `COMPLEMENTARY_REFERENCE`

This field provides additional information without changing the basic dependency model.

#### Dependency constraints

The following rules apply:

1. An edition cannot depend on itself.
2. A pair of editions can have only one dependency record.
3. The dependency direction is always from dependent edition to prerequisite edition.
4. Both `ESSENTIAL` and `RECOMMENDED` dependencies participate in the global acyclicity requirement.
5. If the type of an existing dependency changes, its record should be updated rather than duplicated.
6. Dependencies between different editions of the same work are allowed.

---

## 5. Database Integrity Rules

The following rules should be enforced by PostgreSQL.

### 5.1 Primary keys

Every principal entity has a generated UUID primary key.

The junction tables use composite primary keys.

### 5.2 Foreign keys

Foreign keys maintain referential integrity between entities.

Recommended deletion behaviour:

| Relationship | Deletion behaviour |
|---|---|
| WORK → EDITION | SET NULL |
| PUBLISHER → EDITION | SET NULL |
| EDITION → PHYSICAL_COPY | RESTRICT |
| EDITION → DEPENDENCY | RESTRICT |
| AUTHOR → EDITION_AUTHOR | CASCADE |
| EDITION → EDITION_AUTHOR | CASCADE |
| SUBJECT → EDITION_SUBJECT | CASCADE |

For the subject hierarchy, deleting a parent subject should not silently delete its children. The initial implementation should use a restrictive deletion rule.

### 5.3 Self-dependency prevention

A dependency record must satisfy:

`dependent_edition_id <> prerequisite_edition_id`

This can be implemented with a CHECK constraint.

### 5.4 Duplicate dependency prevention

The ordered pair must be unique:

`UNIQUE (dependent_edition_id, prerequisite_edition_id)`

The reverse pair is a different relationship, but it may be rejected if it creates a cycle.

### 5.5 Cycle prevention

The dependency graph must remain acyclic.

A CHECK constraint alone cannot guarantee this because cycle detection requires examining multiple rows.

A PostgreSQL trigger or controlled stored procedure should therefore validate every new or updated dependency.

The validation must:

1. Consider the proposed edge from the dependent edition to the prerequisite edition.
2. Check whether a path already exists from the prerequisite back to the dependent edition.
3. Reject the operation if such a path exists.
4. Apply to both `ESSENTIAL` and `RECOMMENDED` relationships.
5. Handle concurrent updates safely, so two simultaneous transactions cannot introduce a cycle.

This is a required implementation step, not merely a data-cleaning convention.

---

## 6. Future Extension: EDITION_PROGRESS

A future table may record personal study progress.

It is deliberately excluded from the initial core schema so that bibliographic data and study tracking remain separate.

Possible structure:

| Column | Type | Description |
|---|---|---|
| progress_id | UUID | Unique record identifier |
| edition_id | UUID | Edition being studied |
| study_status | VARCHAR(50) | Not started, in progress, completed |
| personal_priority | INTEGER | Personal priority |
| difficulty | INTEGER | Perceived difficulty |
| started_date | DATE | Date study began |
| completed_date | DATE | Date study finished |
| notes | TEXT | Personal study notes |

This could later support personalised study planning.

---

## 7. CSV Import Strategy

The database will eventually receive information from four existing CSV bibliographies.

The import process should be separated from the final catalogue.

### 7.1 Staging layer

Create staging tables to preserve imported information before inserting it into the main tables.

Each imported row should retain:

- Original source filename.
- Original row identifier or row number.
- Original field values.
- Import date.
- Any import or validation status.

### 7.2 Matching and deduplication

Do not merge records automatically based on title alone.

Potential matching criteria include:

- Title.
- Author or authors.
- ISBN.
- Publisher.
- Publication year.
- Edition information.

Where matching is uncertain, preserve separate records until they can be reviewed manually.

### 7.3 Import workflow

1. Load each CSV into its staging table.
2. Preserve the original values.
3. Normalise fields where necessary.
4. Identify potential duplicate editions.
5. Review uncertain matches.
6. Create or match `WORK` records.
7. Create `EDITION` records.
8. Associate authors and publishers.
9. Record the source provenance.

---

## 8. Planned SQL File Structure

The SQL schema should be divided into numbered files so that changes can be executed in a predictable order.

Suggested repository structure:

```text
agregation-bibliography/
│
├── README.md
│
├── docs/
│   └── database_design.md
│
├── sql/
│   ├── 01_create_work_and_edition.sql
│   ├── 02_create_author_and_publisher.sql
│   ├── 03_create_subject.sql
│   ├── 04_create_physical_copy.sql
│   ├── 05_create_junction_tables.sql
│   ├── 06_create_dependencies.sql
│   └── 07_add_integrity_triggers.sql
│
├── data/
│   └── original/
│
└── imports/
    └── staging/
```

The exact order can be adjusted as implementation progresses, particularly where foreign-key dependencies require tables to be created first.

---

## 9. Planned Analysis

Once the schema and dependency data are in place, SQL queries can be developed to answer questions such as:

### 9.1 Prerequisites of a book

Which editions must be studied before a particular edition?

### 9.2 Dependency depth

How many prerequisite levels separate a given edition from its foundational books?

### 9.3 Most influential editions

Which editions are prerequisites for the greatest number of other editions?

### 9.4 Essential versus recommended dependencies

Which books are strictly necessary, and which are supplementary?

### 9.5 Study sequence

What valid ordering of editions respects all prerequisite relationships?

### 9.6 High-leverage starting points

Which editions unlock the largest portion of the bibliography and are therefore good candidates for early study?

These analyses will use recursive SQL queries and graph-oriented methods.

---

## 10. Implementation Roadmap

The project will be developed incrementally.

| Step | Task | Status |
|---|---|---|
| 1 | Define conceptual model (MCD) | Agreed |
| 2 | Define logical model (MLD) | Agreed in principle |
| 3 | Create WORK and EDITION tables | Initial SQL provided |
| 4 | Create AUTHOR and PUBLISHER tables | To implement |
| 5 | Create SUBJECT and its hierarchy | To implement |
| 6 | Create PHYSICAL_COPY | To implement |
| 7 | Create junction tables | To implement |
| 8 | Create DEPENDENCY | To implement |
| 9 | Implement global cycle prevention | To implement |
| 10 | Import CSV bibliographies | To implement |
| 11 | Develop graph analysis queries | To implement |

---

## 11. Key Decisions Summary

- PostgreSQL is the database management system.
- UUIDs are used for generated primary keys.
- `WORK` and `EDITION` are separate entities.
- `EDITION` is the central unit of the dependency graph.
- An edition may exist without an identified work.
- ISBN is an optional text attribute, not a primary key.
- Multiple editions of the same work are permitted.
- Physical copies are separate from bibliographic editions.
- Authors and subjects have many-to-many relationships with editions.
- Dependencies are manually curated.
- Dependency direction is `dependent → prerequisite`.
- Dependency types are `ESSENTIAL` and `RECOMMENDED`.
- Both dependency types must belong to one globally acyclic graph.
- Duplicate ordered dependency pairs are prohibited.
- Original CSV data must be preserved during import.
- Study progress is a possible future extension.

**The guiding principle:** keep the bibliographic catalogue, physical inventory, and prerequisite graph distinct, while connecting them through edition records. This will make the database easier to maintain and the eventual study-sequence analysis more reliable.

## Business Rules

| # | Rule |
|---|---|
| BR01 | Every entity has a generated identifier. |
| BR02 | ISBN is optional and is not a primary key. |
| BR03 | Different editions of a work are different EDITION records. |
| BR04 | An edition can exist without an associated WORK. |
| BR05 | Each physical copy belongs to exactly one edition. |
| BR06 | Authors and subjects have many-to-many relationships with editions. |
| BR07 | Dependencies connect specific editions. |
| BR08 | Dependencies can be ESSENTIAL or RECOMMENDED. |
| BR09 | Dependencies between editions of the same work are allowed. |
| BR10 | An edition cannot depend on itself. |
| BR11 | The same ordered pair of editions cannot have duplicate dependencies. |
| BR12 | The dependency graph must be acyclic. |
| BR13 | Dependencies are created and maintained manually. |
| BR14 | A dependency's type can be modified without creating a new relationship. |