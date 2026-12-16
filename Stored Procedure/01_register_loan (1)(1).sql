CREATE OR REPLACE PROCEDURE REGISTER_LOAN
(p_book_id NUMBER, p_member_id NUMBER)
AS
    copies NUMBER;
    active_loans NUMBER;
BEGIN
    -- Check available copies
    SELECT AvailableCopies INTO copies
    FROM Books
    WHERE BookID = p_book_id;

    -- Check active loans
    SELECT COUNT(*) INTO active_loans
    FROM Loans
    WHERE BookID = p_book_id
    AND MemberID = p_member_id
    AND ReturnDate IS NULL;

    IF copies = 0 THEN
        RAISE_APPLICATION_ERROR(-20001,
        'No available copies.');

    ELSIF active_loans > 0 THEN
        RAISE_APPLICATION_ERROR(-20002,
        'Member already has an active loan for this book.');

    ELSE
        INSERT INTO Loans
        (LoanID, BookID, MemberID, LoanDate, ReturnDate, Fine)
        VALUES
        (seq_loans.NEXTVAL, p_book_id, p_member_id,
         SYSDATE, NULL, 0);

        UPDATE Books
        SET AvailableCopies = AvailableCopies - 1
        WHERE BookID = p_book_id;

    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20003,
        'Book does not exist.');
END;
/

SHOW ERRORS