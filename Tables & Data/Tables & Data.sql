Create table Books
(
  BookID          NUMBER,
  Title           VARCHAR2(150) NOT NULL,
  Category        VARCHAR2(50)  NOT NULL,
  Price           NUMBER(10,2)  NOT NULL CHECK (Price > 0),
  AvailableCopies NUMBER        DEFAULT 0 NOT NULL CHECK (AvailableCopies >= 0),
  Primary key (BookID)
);

Create table Members
(
  MemberID NUMBER, 
  Name     VARCHAR2(100) NOT NULL,
  Phone    VARCHAR2(20)  NOT NULL UNIQUE,
  Primary key (MemberID)
);

Create table Loans
(
  LoanID     NUMBER,
  BookID     NUMBER NOT NULL,
  MemberID   NUMBER NOT NULL,
  LoanDate   DATE   NOT NULL,
  ReturnDate DATE,
  Fine       NUMBER(8,2) DEFAULT 0 NOT NULL CHECK (Fine >= 0),
  Primary key (LoanID),
  Foreign key (BookID)   references Books(BookID),
  Foreign key (MemberID) references Members(MemberID),
  CHECK (ReturnDate IS NULL OR ReturnDate >= LoanDate)
);

Create table Loans_LOG
(
  LogID      NUMBER,
  LoanID     NUMBER NOT NULL,
  ActionType VARCHAR2(10) NOT NULL CHECK (ActionType IN ('INSERT','UPDATE')),
  ActionTime TIMESTAMP DEFAULT SYSTIMESTAMP,
  Primary key (LogID)
);

CREATE INDEX loans_book_idx   ON Loans (BookID);
CREATE INDEX loans_member_idx ON Loans (MemberID);

CREATE SEQUENCE seq_books     START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_members   START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_loans     START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_loans_log START WITH 1 INCREMENT BY 1;

Insert into Books values (seq_books.NEXTVAL, 'Oracle SQL Fundamentals',  'Programming', 250.00, 5);
Insert into Books values (seq_books.NEXTVAL, 'PL/SQL Programming',       'Programming', 300.00, 3);
Insert into Books values (seq_books.NEXTVAL, 'Database System Concepts', 'Programming', 400.00, 4);
Insert into Books values (seq_books.NEXTVAL, 'A Brief History of Time',  'Science',     180.50, 2);
Insert into Books values (seq_books.NEXTVAL, 'The Selfish Gene',         'Science',     150.00, 0);
Insert into Books values (seq_books.NEXTVAL, 'The Great Gatsby',         'Fiction',      90.75, 6);

Insert into Members values (seq_members.NEXTVAL, 'Ahmed Hassan', '01012345678');
Insert into Members values (seq_members.NEXTVAL, 'Sara Ali',     '01123456789');
Insert into Members values (seq_members.NEXTVAL, 'Omar Khaled',  '01234567890');
Insert into Members values (seq_members.NEXTVAL, 'Mona Ibrahim', '01098765432');
Insert into Members values (seq_members.NEXTVAL, 'Hoda Mahmoud', '01187654321');
Insert into Members values (seq_members.NEXTVAL, 'Youssef Adel', '01276543210');

COMMIT;

GRANT SELECT ON seq_loans TO USER2;

select table_name from user_tables;
select index_name, table_name from user_indexes;
select sequence_name from user_sequences;
select * from Books;
select * from Members;