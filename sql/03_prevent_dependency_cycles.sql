-- ============================================================
-- 03_prevent_dependency_cycles.sql
-- Reject any dependency that would create a cycle.
-- ============================================================

CREATE OR REPLACE FUNCTION prevent_dependency_cycles()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    old_book_id BIGINT;
    old_prerequisite_id BIGINT;
    cycle_found BOOLEAN;
BEGIN
    -- Serialize graph changes so two concurrent transactions
    -- cannot each add one half of a cycle. Released at commit.
    PERFORM pg_advisory_xact_lock(hashtext('dependency_graph'));

    -- On UPDATE, the old version of this edge leaves the graph.
    IF TG_OP = 'UPDATE' THEN
        old_book_id := OLD.book_id;
        old_prerequisite_id := OLD.prerequisite_id;
    END IF;

    -- Follow prerequisites starting from the new prerequisite.
    -- Reaching NEW.book_id means the new edge would close a cycle.
    WITH RECURSIVE reachable(book_id) AS (
        SELECT NEW.prerequisite_id

        UNION

        SELECT d.prerequisite_id
        FROM dependency d
        JOIN reachable r ON d.book_id = r.book_id
        WHERE old_book_id IS NULL
           OR NOT (
                d.book_id = old_book_id
                AND d.prerequisite_id = old_prerequisite_id
           )
    )
    SELECT EXISTS (
        SELECT 1 FROM reachable WHERE book_id = NEW.book_id
    )
    INTO cycle_found;

    IF cycle_found THEN
        RAISE EXCEPTION
            'Dependency would create a cycle: book % cannot depend on book %',
            NEW.book_id, NEW.prerequisite_id
            USING ERRCODE = '23514';
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_prevent_dependency_cycles
BEFORE INSERT OR UPDATE OF book_id, prerequisite_id
ON dependency
FOR EACH ROW
EXECUTE FUNCTION prevent_dependency_cycles();
