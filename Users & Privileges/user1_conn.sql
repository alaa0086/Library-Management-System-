-- File    : user1_conn.sql
-- Run as  : USER1  (connection: USER1_CONN)
-- Needs   : Tables & Data.sql already executed by USER1
SELECT USER FROM dual;

-- Use the ADMIN OPTION received from the Manager
GRANT CREATE SESSION TO USER2;

GRANT SELECT ON Books     TO USER2 WITH GRANT OPTION;
GRANT SELECT ON Members   TO USER2;
GRANT SELECT ON Loans     TO USER2;
GRANT SELECT ON Loans_LOG TO USER2;
GRANT INSERT, UPDATE ON Loans TO USER2;
GRANT UPDATE ON Books         TO USER2;

SELECT grantee, table_name, privilege, grantable
FROM   user_tab_privs_made
ORDER  BY table_name, privilege;