-- =====================================================
-- File    : 08_cleanup_optional.sql
-- Run as  : USER1  (connection: USER1_CONN)
-- Optional: run ONLY after taking all screenshots.
-- Restores LoanID 1 to its original fine (blocking demo changed it).
-- The deadlock demo was rolled back, so nothing to restore there.
-- The demo loan inserted by file 02 and the log rows are kept
-- (they are the evidence for part k).
-- =====================================================
SELECT USER FROM dual;   -- must return USER1

UPDATE Loans SET Fine = 0 WHERE LoanID = 1;
COMMIT;

SELECT LoanID, Fine FROM Loans ORDER BY LoanID;
