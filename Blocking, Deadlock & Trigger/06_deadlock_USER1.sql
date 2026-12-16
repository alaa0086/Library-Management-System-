
-- IMPORTANT: run ONE statement at a time. Auto-commit OFF.
-- Rows used: row A = Loans LoanID 2 , row R = Books BookID 2
--            (no other session should have them locked;
--             the blocking demo used LoanID 1, so it is free)
-- Order: 1 (USER1) -> 2 (USER2) -> 3 (USER1) -> 4 (USER2)
-- =====================================================

SELECT USER FROM dual;   -- must return USER1

-- ---------- Step 1: USER1 locks row A in Loans (no commit) ----------
UPDATE Loans
SET    Fine = Fine + 1
WHERE  LoanID = 2;

-- ... go to file 07 and run Step 2 as USER2, then come back here ...

-- ---------- Step 3: USER1 tries to lock row R in Books -> WAITS ----------
UPDATE Books
SET    Price = Price + 1
WHERE  BookID = 2;

-- Now go to file 07 and run Step 4 as USER2.
-- Within a few seconds ONE of the two sessions gets:
--   ORA-00060: deadlock detected while waiting for resource
-- (usually USER2, because its request closes the cycle).
-- Take a screenshot of the error.

-- ---------- Step 5: resolve the deadlock (ORDER MATTERS) ----------
-- Oracle rolls back ONLY the statement that failed with ORA-00060,
-- NOT the whole transaction. The session that got the error still
-- holds its first row lock, so the other session is still waiting.
--
--   5a) The session that RECEIVED ORA-00060 runs ROLLBACK first.
--       This releases its lock.
--   5b) The OTHER session's waiting UPDATE now completes
--       ("1 row updated."). Take a screenshot.
--   5c) The other session then runs ROLLBACK too.
--
-- If USER2 got the error (usual case):
--     USER2 -> ROLLBACK;   then   USER1 -> ROLLBACK;
-- If USER1 got the error:
--     USER1 -> ROLLBACK;   then   USER2 -> ROLLBACK;
ROLLBACK;

-- Check that nothing was changed (both must show the original values)
SELECT LoanID, Fine  FROM Loans WHERE LoanID = 2;
SELECT BookID, Price FROM Books WHERE BookID = 2;
