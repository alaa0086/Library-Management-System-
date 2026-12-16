
-- IMPORTANT: run ONE statement at a time. Auto-commit OFF.
--            Run this AFTER Step A1 (file 03) and BEFORE Step A2.
-- =====================================================

SELECT USER FROM dual;   -- must return USER2

-- ---------- Step B1: update the SAME row ----------
-- This statement will HANG (wait) because USER1 holds the row lock.
UPDATE USER1.Loans
SET    Fine = Fine + 1
WHERE  LoanID = 1;

-- Leave this window waiting, go to file 05 (Manager).
-- After USER1 commits (Step A2) this UPDATE finishes: "1 row updated."

-- ---------- Step B2: after it completes ----------
SELECT LoanID, Fine FROM USER1.Loans WHERE LoanID = 1;   -- Fine increased by 2 in total
COMMIT;
