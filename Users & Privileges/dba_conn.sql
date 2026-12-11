-- File    : dba_conn.sql
-- Run as  : SYS  (connection: SYS_PDB)
SELECT USER FROM dual;

-- ---------- Part (a): DBA creates MANAGER_ROLE and MANAGER_USER ----------
CREATE ROLE MANAGER_ROLE;
GRANT CREATE SESSION, CREATE USER, ALTER USER,
      GRANT ANY PRIVILEGE TO MANAGER_ROLE;
CREATE USER MANAGER_USER IDENTIFIED BY "Manager#123" DEFAULT TABLESPACE USERS;
GRANT MANAGER_ROLE TO MANAGER_USER;

-- ---------- Documentation queries (run after all other files) ----------

SELECT grantee, privilege, admin_option
FROM   dba_sys_privs
WHERE  grantee IN ('MANAGER_ROLE','USER1','USER2')
ORDER  BY grantee, privilege;

SELECT grantee, granted_role
FROM   dba_role_privs
WHERE  grantee IN ('MANAGER_USER','USER1','USER2');

SELECT grantee, table_name, privilege, grantable
FROM   dba_tab_privs
WHERE  owner = 'USER1'
ORDER  BY table_name, privilege;

SELECT username, account_status
FROM   dba_users
WHERE  username IN ('MANAGER_USER','USER1','USER2');

GRANT SELECT ON v_$session TO MANAGER_ROLE;