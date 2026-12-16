-- Run as USER2

-- Before testing
SELECT BookID, AvailableCopies
FROM USER1.Books
ORDER BY BookID;

SELECT * FROM USER1.Loans;

-- Test 1: Successful loan
BEGIN
    USER1.REGISTER_LOAN(6, 6);
    COMMIT;
END;
/

-- Test 2: No available copies (-20001)
EXEC USER1.REGISTER_LOAN(5, 2);

-- Test 3: Already has an active loan (-20002)
EXEC USER1.REGISTER_LOAN(4, 3);

-- Test 4: Book does not exist (-20003)
EXEC USER1.REGISTER_LOAN(100, 2);

-- After testing
SELECT BookID, AvailableCopies
FROM USER1.Books
ORDER BY BookID;

SELECT * FROM USER1.Loans;