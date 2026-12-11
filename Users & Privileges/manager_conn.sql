-- =====================================================
-- File    : manager_conn.sql
-- Run as  : MANAGER_USER   (connection: MANAGER_CONN)
-- Project : Library Management System (Project 1)
-- Parts   : (a) step 2  +  (c)
-- Note    : Run ONCE. Re-running gives ORA-01920 (harmless).
-- =====================================================

-- Verify who you are (must return MANAGER_USER)
SELECT USER FROM dual;

-- ---------- Part (a): Manager creates USER1 and USER2 ----------
CREATE USER USER1 IDENTIFIED BY "User1#123" DEFAULT TABLESPACE USERS;
CREATE USER USER2 IDENTIFIED BY "User2#123" DEFAULT TABLESPACE USERS;

-- System privilege WITH ADMIN OPTION (USER1 can pass it on to USER2)
GRANT CREATE SESSION TO USER1 WITH ADMIN OPTION;

-- Object-creation privileges, granted directly (not via a role)
GRANT CREATE TABLE, CREATE SEQUENCE, CREATE VIEW,
      CREATE PROCEDURE, CREATE TRIGGER TO USER1;

-- Storage quota for USER1
ALTER USER USER1 QUOTA UNLIMITED ON USERS;

-- ---------- Part (c): ALTER USER on USER2 ----------
ALTER USER USER2 ACCOUNT LOCK;
ALTER USER USER2 ACCOUNT UNLOCK;            -- never leave USER2 locked
ALTER USER USER2 IDENTIFIED BY "User2#123";

-- Current session: username, SID, SERIAL#
SELECT username, sid, serial#
FROM   v$session
WHERE  sid = SYS_CONTEXT('USERENV','SID');
