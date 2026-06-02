
--------------------------------------------------
-- QUERY 1
-- DISPLAY ALL BOOKS
--------------------------------------------------

SELECT *
FROM BOOK;

--------------------------------------------------
-- QUERY 2
-- AVAILABLE BOOKS
--------------------------------------------------

SELECT *
FROM available_books;

--------------------------------------------------
-- QUERY 3
-- BOOKS BORROWED BY USERS
--------------------------------------------------

SELECT
    u.name,
    b.title,
    t.issue_date,
    t.status
FROM USER u
JOIN TRANSACTION t
ON u.user_id = t.user_id
JOIN BOOK_COPY bc
ON t.copy_id = bc.copy_id
JOIN BOOK b
ON bc.book_id = b.book_id;

--------------------------------------------------
-- QUERY 4
-- USERS WITH ACTIVE RESERVATIONS
--------------------------------------------------

SELECT
    u.name,
    b.title,
    r.reservation_date
FROM RESERVATION r
JOIN USER u
ON r.user_id = u.user_id
JOIN BOOK b
ON r.book_id = b.book_id
WHERE r.status = 'ACTIVE';

--------------------------------------------------
-- QUERY 5
-- FINE DETAILS OF USERS
--------------------------------------------------

SELECT *
FROM fine_details;

--------------------------------------------------
-- QUERY 6
-- MOST BORROWED BOOKS
--------------------------------------------------

SELECT
    b.title,
    COUNT(*) AS times_borrowed
FROM TRANSACTION t
JOIN BOOK_COPY bc
ON t.copy_id = bc.copy_id
JOIN BOOK b
ON bc.book_id = b.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC;

--------------------------------------------------
-- QUERY 7
-- BOOKS WITH AUTHOR NAMES
--------------------------------------------------

SELECT
    b.title,
    a.name AS author_name
FROM BOOK_AUTHOR ba
JOIN BOOK b
ON ba.book_id = b.book_id
JOIN AUTHOR a
ON ba.author_id = a.author_id;

--------------------------------------------------
-- QUERY 8
-- USERS WHO BORROWED BOOKS
--------------------------------------------------

SELECT DISTINCT
    u.name
FROM USER u
JOIN TRANSACTION t
ON u.user_id = t.user_id;

--------------------------------------------------
-- QUERY 9
-- TOTAL FINE COLLECTED
--------------------------------------------------

SELECT
    SUM(amount) AS total_fine
FROM FINE;

--------------------------------------------------
-- QUERY 10
-- USERS AND THEIR PHONE NUMBERS
--------------------------------------------------

SELECT
    u.name,
    up.phone_number
FROM USER u
JOIN USER_PHONE up
ON u.user_id = up.user_id;
