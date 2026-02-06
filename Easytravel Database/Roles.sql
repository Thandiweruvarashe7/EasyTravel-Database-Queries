-- ==================================================
-- CREATE ROLES
-- ==================================================
DO $$
BEGIN
    -- Admin role
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'admin_role') THEN
        CREATE ROLE admin_role LOGIN PASSWORD 'admin123';
    END IF;

    -- Travel agent role
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'travel_agent_role') THEN
        CREATE ROLE travel_agent_role LOGIN PASSWORD 'agent123';
    END IF;

    -- Customer role
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'customer_role') THEN
        CREATE ROLE customer_role LOGIN PASSWORD 'customer123';
    END IF;
END
$$;

-- ==================================================
-- GRANT DATABASE CONNECT
-- ==================================================
GRANT CONNECT ON DATABASE easytravel_db TO admin_role, travel_agent_role, customer_role;

-- ==================================================
-- ADMIN ROLE: FULL ACCESS (CRUD)
-- ==================================================
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_role;

-- ==================================================
-- TRAVEL AGENT: MIXED ACCESS
-- ==================================================
-- Bookings: INSERT + UPDATE
GRANT INSERT, UPDATE ON bookings TO travel_agent_role;

-- Flights: READ only
GRANT SELECT ON flights TO travel_agent_role;

-- Payments: READ + DELETE
GRANT SELECT, DELETE ON payments TO travel_agent_role;

-- ==================================================
-- CUSTOMER: LIMITED ACCESS
-- ==================================================
-- Bookings: READ + UPDATE
GRANT SELECT, UPDATE ON bookings TO customer_role;

-- Campaigns: READ only
GRANT SELECT ON campaigns TO customer_role;

-- ==================================================
-- SHOW PERMISSIONS (OPTIONAL FOR DEMO)
-- ==================================================
-- This will show what privileges each role has
SELECT grantee, privilege_type, table_name
FROM information_schema.role_table_grants
WHERE grantee IN ('admin_role', 'travel_agent_role', 'customer_role');