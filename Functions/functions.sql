
-- Function 1
CREATE OR REPLACE FUNCTION FN_AVG_FINE_BY_CATEGORY
(
    p_category IN VARCHAR2
)
RETURN NUMBER
IS
    v_avg_fine NUMBER;
BEGIN
    SELECT NVL(AVG(l.Fine),0)
    INTO v_avg_fine
    FROM Loans l
    JOIN Books b
        ON l.BookID = b.BookID
    WHERE UPPER(TRIM(b.Category)) = UPPER(TRIM(p_category));

    RETURN v_avg_fine;
END;
/



SELECT FN_AVG_FINE_BY_CATEGORY('Programming')
FROM dual;



--Function 2
CREATE OR REPLACE FUNCTION FN_TOTAL_FINE_BY_MEMBER
(
    p_member_id IN NUMBER
)
RETURN NUMBER
IS
    v_total_fine NUMBER;
BEGIN
    SELECT NVL(SUM(Fine), 0)
    INTO v_total_fine
    FROM Loans
    WHERE MemberID = p_member_id;

    RETURN v_total_fine;
END;
/



SELECT FN_TOTAL_FINE_BY_MEMBER(2)
FROM dual;



--Function 3
CREATE OR REPLACE FUNCTION FN_MOST_BORROWED_BOOK
RETURN VARCHAR2
IS
    v_book_title Books.Title%TYPE;
BEGIN
    SELECT Title
    INTO v_book_title
    FROM (
        SELECT b.Title, COUNT(l.LoanID) AS loan_count
        FROM Books b
        JOIN Loans l
            ON b.BookID = l.BookID
        GROUP BY b.BookID, b.Title
        ORDER BY loan_count DESC, b.BookID ASC
    )
    WHERE ROWNUM = 1;

    RETURN v_book_title;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'No loans yet';
END;
/


SELECT FN_MOST_BORROWED_BOOK()
FROM dual;



SELECT object_name, status
FROM user_objects
WHERE object_type = 'FUNCTION'
ORDER BY object_name;





SELECT FN_MOST_BORROWED_BOOK()
FROM dual;



-- SELECT object_name, status
-- FROM user_objects
-- WHERE object_type = 'FUNCTION'
-- ORDER BY object_name;
