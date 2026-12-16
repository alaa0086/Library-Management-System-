
SELECT USER FROM dual;   -- must return USER2

-- Log contents BEFORE the demo
SELECT * FROM USER1.Loans_LOG ORDER BY LogID;

-- ---------- 1) one new INSERT ----------
INSERT INTO USER1.Loans (LoanID, BookID, MemberID, LoanDate, ReturnDate, Fine)
VALUES (USER1.seq_loans.NEXTVAL, 6, 6, SYSDATE, NULL, 0);
COMMIT;

-- ---------- 2) one UPDATE (on the loan we just inserted) ----------
UPDATE USER1.Loans
SET    ReturnDate = SYSDATE,
       Fine       = 5
WHERE  LoanID = (SELECT MAX(LoanID) FROM USER1.Loans);
COMMIT;

-- ---------- 3) show the log: one INSERT row and one UPDATE row ----------
SELECT LogID, LoanID, ActionType,
       TO_CHAR(ActionTime,'YYYY-MM-DD HH24:MI:SS.FF3') AS ActionTime
FROM   USER1.Loans_LOG
ORDER  BY LogID;
