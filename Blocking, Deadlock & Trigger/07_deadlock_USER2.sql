
-- IMPORTANT: run ONE statement at a time. Auto-commit OFF.
-- =====================================================

SELECT USER FROM dual;   -- must return USER2

-- ---------- Step 2: USER2 locks row R in Books (no commit) ----------
-- (run after Step 1 of file 06)
UPDATE USER1.Books
SET    Price = Price + 1
WHERE  BookID = 2;

-- ---------- Step 4: USER2 tries to lock row A in Loans ----------
-- (run after Step 3 of file 06, while USER1 is waiting)
UPDATE USER1.Loans
SET    Fine = Fine + 1
WHERE  LoanID = 2;

-- Expected within a few seconds, in one of the two sessions:
--   ORA-00060: deadlock detected while waiting for resource
-- Take a screenshot of the error.

-- ---------- Step 5: resolve the deadlock (ORDER MATTERS) ----------
-- Oracle rolls back ONLY the failed statement, not the whole transaction.
-- The session that got the error still holds its first row lock.
--   - If THIS session (USER2) received ORA-00060: run ROLLBACK now,
--     then USER1's waiting UPDATE completes, then USER1 runs ROLLBACK.
--   - If USER1 received the error: wait until USER1 runs ROLLBACK,
--     your UPDATE then completes ("1 row updated."), then run ROLLBACK.
ROLLBACK;

-- Check that nothing was changed
SELECT LoanID, Fine  FROM USER1.Loans WHERE LoanID = 2;
SELECT BookID, Price FROM USER1.Books WHERE BookID = 2;
