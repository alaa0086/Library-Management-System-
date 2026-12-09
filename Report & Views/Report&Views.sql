
SET SERVEROUTPUT ON SIZE UNLIMITED
SET LINESIZE 200
SET PAGESIZE 100


-- =====================================================
-- Part (f): Loans report (Cursor FOR LOOP + IF / ELSIF)
-- =====================================================
DECLARE
  CURSOR c_loans IS
    SELECT l.LoanID, b.Title, m.Name AS MemberName,
           l.LoanDate, l.ReturnDate, l.Fine
    FROM   Loans l
    JOIN   Books   b ON b.BookID   = l.BookID
    JOIN   Members m ON m.MemberID = l.MemberID
    ORDER  BY l.LoanID;

  v_status VARCHAR2(30);
BEGIN
  DBMS_OUTPUT.PUT_LINE(
      RPAD('LoanID', 8)     || RPAD('Book Title', 28)  || RPAD('Member', 18) ||
      RPAD('LoanDate', 13)  || RPAD('ReturnDate', 13)  || RPAD('Fine', 10)   ||
      'Status');
  DBMS_OUTPUT.PUT_LINE(RPAD('-', 110, '-'));

  FOR r IN c_loans LOOP

    IF r.ReturnDate IS NULL THEN
      v_status := 'ACTIVE';
    ELSIF r.Fine > 0 THEN
      v_status := 'RETURNED (with fine)';
    ELSE
      v_status := 'RETURNED';
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        RPAD(r.LoanID, 8)                                       ||
        RPAD(r.Title, 28)                                       ||
        RPAD(r.MemberName, 18)                                  ||
        RPAD(TO_CHAR(r.LoanDate, 'YYYY-MM-DD'), 13)             ||
        RPAD(NVL(TO_CHAR(r.ReturnDate, 'YYYY-MM-DD'), '-'), 13) ||
        RPAD(TO_CHAR(r.Fine, 'FM999990.00'), 10)                ||
        v_status);

  END LOOP;
END;
/


-- =====================================================
-- Part (g): Members with at least one fine,
-- their number of loans and total fines
-- =====================================================
SELECT m.MemberID,
       m.Name,
       m.Phone,
       COUNT(l.LoanID) AS Number_Of_Loans,
       SUM(l.Fine)     AS Total_Fines
FROM   Members m
JOIN   Loans   l ON l.MemberID = m.MemberID
GROUP  BY m.MemberID, m.Name, m.Phone
HAVING SUM(l.Fine) > 0
ORDER  BY Total_Fines DESC;


-- =====================================================
-- Part (h-1): Loan details view
-- =====================================================
CREATE OR REPLACE VIEW V_Loans_DETAILS AS
SELECT l.LoanID,
       b.Title AS Book_Title,
       b.Category,
       m.Name  AS Member_Name,
       m.Phone,
       l.LoanDate,
       l.ReturnDate,
       l.Fine,
       CASE
         WHEN l.ReturnDate IS NULL THEN 'ACTIVE'
         WHEN l.Fine > 0           THEN 'RETURNED (with fine)'
         ELSE                           'RETURNED'
       END AS Loan_Status
FROM   Loans l
JOIN   Books   b ON b.BookID   = l.BookID
JOIN   Members m ON m.MemberID = l.MemberID;

SELECT * FROM V_Loans_DETAILS ORDER BY LoanID;


-- =====================================================
-- Part (h-2): Summary per book category
-- LEFT JOIN keeps categories that have no loans yet
-- =====================================================
CREATE OR REPLACE VIEW V_Loans_SUMMARY AS
SELECT b.Category,
       COUNT(l.LoanID) AS Total_Loans,
       COUNT(CASE WHEN l.LoanID IS NOT NULL
                   AND l.ReturnDate IS NULL THEN 1 END) AS Active_Loans,
       NVL(SUM(l.Fine), 0) AS Total_Fines
FROM   Books b
LEFT JOIN Loans l ON l.BookID = b.BookID
GROUP  BY b.Category;

SELECT * FROM V_Loans_SUMMARY ORDER BY Category;