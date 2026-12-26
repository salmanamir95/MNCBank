-- Rule: every table must be written with its schema (core.customer, not customer).
-- How: an empty search_path means PostgreSQL has no default schema to look in.
-- Applies to the database you are connected to, for NEW connections only.

DO $$
BEGIN
    EXECUTE format('ALTER DATABASE %I SET search_path = %L', current_database(), '');
END
$$;

-- Check after reconnecting (should be empty: ""):
-- SHOW search_path;

-- Undo:
-- ALTER DATABASE <database_name> RESET search_path;
