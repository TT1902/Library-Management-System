

--------------------------------------------------
-- CATEGORY
--------------------------------------------------

INSERT INTO CATEGORY(category_name) VALUES
('Computer Science'),
('Electronics'),
('Mathematics'),
('Physics'),
('Literature'),
('Cyber Security');

--------------------------------------------------
-- PUBLISHER
--------------------------------------------------

INSERT INTO PUBLISHER(name, address) VALUES
('Pearson','USA'),
('McGraw Hill','USA'),
('Oxford Press','United Kingdom'),
('Springer','Germany'),
('Wiley','USA');

--------------------------------------------------
-- AUTHOR
--------------------------------------------------

INSERT INTO AUTHOR(name) VALUES
('Andrew Tanenbaum'),
('Dennis Ritchie'),
('Bjarne Stroustrup'),
('Thomas Cormen'),
('H.C. Verma'),
('William Shakespeare'),
('Stephen Hawking'),
('Charles Petzold'),
('Bruce Schneier'),
('James Stewart');

--------------------------------------------------
-- BRANCH
--------------------------------------------------

INSERT INTO BRANCH(branch_name, location) VALUES
('Central Library','Main Campus'),
('Engineering Library','Block A'),
('Science Library','Block B'),
('Digital Library','Online Access');

--------------------------------------------------
-- USER
--------------------------------------------------

INSERT INTO USER
(name,email,address,role,membership_date,status)
VALUES
('Arjun Kumar','arjun@gmail.com','Bangalore','Student','2025-01-10','ACTIVE'),
('Priya Sharma','priya@gmail.com','Mumbai','Student','2025-01-15','ACTIVE'),
('Rahul Verma','rahul@gmail.com','Delhi','Faculty','2024-12-20','ACTIVE'),
('Sneha Reddy','sneha@gmail.com','Hyderabad','Student','2025-02-10','ACTIVE'),
('Kiran Das','kiran@gmail.com','Kolkata','Admin','2024-11-11','ACTIVE'),
('Anjali Mehta','anjali@gmail.com','Pune','Faculty','2025-01-05','ACTIVE'),
('Vikram Singh','vikram@gmail.com','Chennai','Student','2025-02-14','ACTIVE'),
('Neha Kapoor','neha@gmail.com','Delhi','Student','2025-02-16','ACTIVE'),
('Rohit Jain','rohit@gmail.com','Mumbai','Student','2025-02-20','ACTIVE'),
('Aditi Rao','aditi@gmail.com','Bangalore','Student','2025-02-21','ACTIVE');

--------------------------------------------------
-- USER_PHONE
--------------------------------------------------

INSERT INTO USER_PHONE(user_id,phone_number) VALUES
(1,'9876543210'),
(2,'9876543211'),
(3,'9876543212'),
(4,'9876543213'),
(5,'9876543214'),
(6,'9876543215'),
(7,'9876543216'),
(8,'9876543217'),
(9,'9876543218'),
(10,'9876543219');

--------------------------------------------------
-- BOOK
--------------------------------------------------

INSERT INTO BOOK
(title,isbn,publication_year,publisher_id,category_id)
VALUES
('Operating Systems','ISBN001',2018,1,1),
('C Programming','ISBN002',2016,2,1),
('C++ Programming','ISBN003',2017,2,1),
('Data Structures','ISBN004',2019,1,1),
('Algorithms','ISBN005',2018,4,3),
('Concepts of Physics','ISBN006',2015,3,4),
('Hamlet','ISBN007',2000,3,5),
('A Brief History of Time','ISBN008',2012,4,4),
('Cryptography Basics','ISBN009',2021,5,6),
('Computer Networks','ISBN010',2020,1,1);

--------------------------------------------------
-- BOOK_AUTHOR
--------------------------------------------------

INSERT INTO BOOK_AUTHOR(book_id,author_id) VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,4),
(6,5),
(7,6),
(8,7),
(9,9),
(10,1);

--------------------------------------------------
-- BOOK_COPY
--------------------------------------------------

INSERT INTO BOOK_COPY(book_id,branch_id,status)
VALUES
(1,1,'AVAILABLE'),
(1,2,'ISSUED'),
(2,1,'AVAILABLE'),
(2,2,'AVAILABLE'),
(3,1,'AVAILABLE'),
(3,3,'ISSUED'),
(4,2,'AVAILABLE'),
(4,3,'AVAILABLE'),
(5,1,'AVAILABLE'),
(6,2,'AVAILABLE'),
(7,3,'AVAILABLE'),
(8,4,'AVAILABLE'),
(9,1,'ISSUED'),
(10,2,'AVAILABLE');

--------------------------------------------------
-- TRANSACTION
--------------------------------------------------

INSERT INTO TRANSACTION
(user_id,copy_id,issue_date,due_date,return_date,status)
VALUES
(1,2,'2025-05-01','2025-05-10','2025-05-12','RETURNED'),
(2,6,'2025-05-02','2025-05-12',NULL,'ISSUED'),
(3,13,'2025-05-03','2025-05-13',NULL,'ISSUED'),
(4,5,'2025-05-05','2025-05-15','2025-05-14','RETURNED'),
(5,3,'2025-05-06','2025-05-16','2025-05-18','RETURNED');

--------------------------------------------------
-- RESERVATION
--------------------------------------------------

INSERT INTO RESERVATION
(user_id,book_id,reservation_date,status)
VALUES
(1,5,'2025-05-10','ACTIVE'),
(2,8,'2025-05-11','COMPLETED'),
(4,2,'2025-05-12','ACTIVE'),
(7,9,'2025-05-13','ACTIVE');

--------------------------------------------------
-- FINE
--------------------------------------------------

INSERT INTO FINE
(transaction_id,amount,payment_status)
VALUES
(1,10.00,'PAID'),
(5,20.00,'UNPAID');

--------------------------------------------------
-- PAYMENT
--------------------------------------------------

INSERT INTO PAYMENT
(fine_id,amount,payment_date,method)
VALUES
(1,10.00,'2025-05-15','UPI');

--------------------------------------------------
-- EBOOK
--------------------------------------------------

INSERT INTO EBOOK
(book_id,file_url,access_level)
VALUES
(1,'ebooks/os.pdf','STUDENT'),
(2,'ebooks/cprogramming.pdf','PUBLIC'),
(8,'ebooks/time.pdf','FACULTY'),
(9,'ebooks/crypto.pdf','STUDENT');

--------------------------------------------------
-- ACTIVITY_LOG
--------------------------------------------------

INSERT INTO ACTIVITY_LOG(user_id,action)
VALUES
(1,'Issued a book'),
(2,'Reserved a book'),
(3,'Returned a book'),
(4,'Logged in'),
(5,'Paid fine'),
(6,'Viewed ebook'),
(7,'Issued a book'),
(8,'Reserved a book');
