
-- Needs   : MANAGER_ROLE has SELECT on SYS.V_$SESSION (see dba_conn.sql)
--
-- Run this WHILE Session B is waiting (after Steps A1 and B1,
-- before Step A2). Take a screenshot of both results.
-- =====================================================

SELECT USER FROM dual;   -- must return MANAGER_USER

COLUMN username  FORMAT A10
COLUMN event     FORMAT A36
COLUMN demo_role FORMAT A28
SET LINESIZE 200

-- ---------- Query 1: both sessions with their role in the demo ----------
SELECT s.username,
       s.sid,
       s.serial#,
       s.status,
       s.event,
       s.blocking_session,
       CASE
         WHEN s.blocking_session IS NOT NULL
           THEN 'WAITING session (blocked)'
         WHEN s.sid IN (SELECT blocking_session
                        FROM   v$session
                        WHERE  blocking_session IS NOT NULL)
           THEN 'BLOCKER session'
       END AS demo_role
FROM   v$session s
WHERE  s.username IN ('USER1','USER2')
ORDER  BY s.username;

-- ---------- Query 2: who blocks whom (one line) ----------
SELECT b.username AS blocker_user,
       b.sid      AS blocker_sid,
       b.serial#  AS blocker_serial,
       w.username AS waiting_user,
       w.sid      AS waiting_sid,
       w.serial#  AS waiting_serial,
       w.event    AS waiting_event,
       w.seconds_in_wait
FROM   v$session w
JOIN   v$session b ON b.sid = w.blocking_session
WHERE  w.blocking_session IS NOT NULL;

-- Expected: the waiting session shows EVENT = 'enq: TX - row lock contention'
-- and BLOCKING_SESSION = the SID of USER1.
-- Now go back to USER1 and run Step A2 (COMMIT).
