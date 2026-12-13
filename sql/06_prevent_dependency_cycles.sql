-- ============================================================
-- 07_prevent_dependency_cycles.sql
-- Prevent cycles in the dependency graph
-- ============================================================

CREATE OR REPLACE FUNCTION prevent_dependency_cycles()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    cycle_found BOOLEAN;
    excluded_dependency_id UUID := NULL;
BEGIN

    -- Serialize dependency graph modifications.
    -- The lock is held until the transaction ends.
    PERFORM pg_advisory_xact_lock(2147483000, 1);

    -- When updating, exclude the old version of this edge
    -- from the graph being checked.
    IF TG_OP = 'UPDATE' THEN
        excluded_dependency_id := OLD.dependency_id;
    END IF;

    -- Starting at the proposed prerequisite, follow
    -- all existing dependency edges.
    --
    -- If we can reach the proposed dependent edition,
    -- inserting the new edge would create a cycle.

    WITH RECURSIVE reachable(edition_id) AS (

        -- Start with the proposed prerequisite
        SELECT NEW.prerequisite_edition_id

        UNION

        -- Follow existing dependencies
        SELECT d.prerequisite_edition_id
        FROM dependency d
        JOIN reachable r
            ON d.dependent_edition_id = r.edition_id
        WHERE
            excluded_dependency_id IS NULL
            OR d.dependency_id <> excluded_dependency_id
    )

    SELECT EXISTS (
        SELECT 1
        FROM reachable
        WHERE edition_id = NEW.dependent_edition_id
    )
    INTO cycle_found;

    IF cycle_found THEN
        RAISE EXCEPTION
            'Dependency would create a cycle: edition % cannot depend on edition %',
            NEW.dependent_edition_id,
            NEW.prerequisite_edition_id
            USING ERRCODE = '23514';
    END IF;

    RETURN NEW;
END;
$$;


-- ============================================================
-- Create trigger
-- ============================================================

CREATE TRIGGER trg_prevent_dependency_cycles

BEFORE INSERT OR UPDATE OF
    dependent_edition_id,
    prerequisite_edition_id

ON dependency

FOR EACH ROW

EXECUTE FUNCTION prevent_dependency_cycles();