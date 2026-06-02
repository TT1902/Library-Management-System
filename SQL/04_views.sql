

--------------------------------------------------
-- VIEW 1 : AVAILABLE BOOKS
--------------------------------------------------

CREATE VIEW available_books AS
SELECT
    b.book_id,
    b.title,
    bc.copy_id,
    br.branch_name,
    bc.status
FROM BOOK b
JOIN BOOK_COPY bc
ON b.book_id = bc.book_id
JOIN BRANCH br
ON bc.branch_id = br.branch_id
WHERE bc.status = 'AVAILABLE';

--------------------------------------------------
-- VIEW 2 : ISSUED / OVERDUE BOOKS
--------------------------------------------------

CREATE VIEW overdue_books AS
SELECT
    t.transaction_id,
    u.name AS user_name,
    b.title,
    t.issue_date,
    t.due_date,
    t.return_date,
    t.status
FROM TRANSACTION t
JOIN USER u
ON t.user_id = u.user_id
JOIN BOOK_COPY bc
ON t.copy_id = bc.copy_id
JOIN BOOK b
ON bc.book_id = b.book_id
WHERE t.status = 'ISSUED';

--------------------------------------------------
-- VIEW 3 : USER BORROWED BOOKS
--------------------------------------------------

CREATE VIEW user_borrowed_books AS
SELECT
    u.user_id,
    u.name,
    b.title,
    t.issue_date,
    t.due_date,
    t.status
FROM USER u
JOIN TRANSACTION t
ON u.user_id = t.user_id
JOIN BOOK_COPY bc
ON t.copy_id = bc.copy_id
JOIN BOOK b
ON bc.book_id = b.book_id;

--------------------------------------------------
-- VIEW 4 : FINE DETAILS
--------------------------------------------------

CREATE VIEW fine_details AS
SELECT
    f.fine_id,
    u.name,
    b.title,
    f.amount,
    f.payment_status
FROM FINE f
JOIN TRANSACTION t
ON f.transaction_id = t.transaction_id
JOIN USER u
ON t.user_id = u.user_id
JOIN BOOK_COPY bc
ON t.copy_id = bc.copy_id
JOIN BOOK b
ON bc.book_id = b.book_id;
