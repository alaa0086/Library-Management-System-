
-- IMPORTANT: run ONE statement at a time (Ctrl+Enter / F9).
--            Do NOT run the whole file with F5.
--            Make sure auto-commit is OFF.
-- Order of the whole demo:
--   A1 (this file) -> B1 (file 04) -> C1 (file 05) -> A2 (this file) -> B (shows completion)
-- =====================================================

SELECT USER FROM dual;   -- must return USER1

-- ---------- Step A1: update one row and DO NOT COMMIT ----------
UPDATE Loans
SET    Fine = Fine + 1
WHERE  LoanID = 1;

-- ... now go to file 04 (USER2), then file 05 (Manager) ...

-- ---------- Step A2: after the Manager has captured the output ----------
COMMIT;      -- (or ROLLBACK;)  -> Session B's update completes right after this
