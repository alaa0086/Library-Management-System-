-- =====================================================
-- File    : user2_conn.sql
-- Run as  : USER2   (connection: USER2_CONN)
-- Project : Library Management System (Project 1)
-- Part    : (a) step 5 - USER2 inserts 5 valid rows into Loans
-- Needs   : USER1 must have already run the grants
--           (SELECT on all tables, INSERT/UPDATE on Loans,
--            UPDATE on Books) and created seq_loans + grant on it.
-- =====================================================

-- Verify who you are (must return USER2)
SELECT USER FROM dual;

-- 5 valid rows: mix of RETURNED, RETURNED with fine, and ACTIVE
INSERT INTO USER1.Loans (LoanID, BookID, MemberID, LoanDate, ReturnDate, Fine)
VALUES (USER1.seq_loans.NEXTVAL, 1, 1, SYSDATE-20, SYSDATE-10, 0);

INSERT INTO USER1.Loans (LoanID, BookID, MemberID, LoanDate, ReturnDate, Fine)
VALUES (USER1.seq_loans.NEXTVAL, 2, 2, SYSDATE-15, SYSDATE-3, 15.50);

INSERT INTO USER1.Loans (LoanID, BookID, MemberID, LoanDate, ReturnDate, Fine)
VALUES (USER1.seq_loans.NEXTVAL, 4, 3, SYSDATE-8, NULL, 0);

INSERT INTO USER1.Loans (LoanID, BookID, MemberID, LoanDate, ReturnDate, Fine)
VALUES (USER1.seq_loans.NEXTVAL, 1, 4, SYSDATE-12, SYSDATE-2, 8.00);

INSERT INTO USER1.Loans (LoanID, BookID, MemberID, LoanDate, ReturnDate, Fine)
VALUES (USER1.seq_loans.NEXTVAL, 3, 5, SYSDATE-5, NULL, 0);

COMMIT;

-- Show the data (should return 5 rows)
SELECT * FROM USER1.Loans;

-- Privileges USER2 received (documentation for Part a)
SELECT owner, table_name, privilege, grantable
FROM   user_tab_privs_recd
ORDER  BY table_name, privilege;



