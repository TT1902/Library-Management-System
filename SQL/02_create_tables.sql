USE library_management_system;

-- USER TABLE
CREATE TABLE USER (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255),
    role VARCHAR(50),
    membership_date DATE,
    status VARCHAR(20)
);

-- USER_PHONE TABLE
CREATE TABLE USER_PHONE (
    user_id INT,
    phone_number VARCHAR(15),

    PRIMARY KEY (user_id, phone_number),

    FOREIGN KEY (user_id)
    REFERENCES USER(user_id)
    ON DELETE CASCADE
);

-- CATEGORY TABLE
CREATE TABLE CATEGORY (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

-- PUBLISHER TABLE
CREATE TABLE PUBLISHER (
    publisher_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    address VARCHAR(255)
);

-- AUTHOR TABLE
CREATE TABLE AUTHOR (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100)
);

-- BOOK TABLE
CREATE TABLE BOOK (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    publication_year INT,

    publisher_id INT,
    category_id INT,

    FOREIGN KEY (publisher_id)
    REFERENCES PUBLISHER(publisher_id),

    FOREIGN KEY (category_id)
    REFERENCES CATEGORY(category_id)
);

-- BOOK_AUTHOR TABLE
CREATE TABLE BOOK_AUTHOR (
    book_id INT,
    author_id INT,

    PRIMARY KEY (book_id, author_id),

    FOREIGN KEY (book_id)
    REFERENCES BOOK(book_id)
    ON DELETE CASCADE,

    FOREIGN KEY (author_id)
    REFERENCES AUTHOR(author_id)
    ON DELETE CASCADE
);

-- BRANCH TABLE
CREATE TABLE BRANCH (
    branch_id INT PRIMARY KEY AUTO_INCREMENT,
    branch_name VARCHAR(100),
    location VARCHAR(255)
);

-- BOOK_COPY TABLE
CREATE TABLE BOOK_COPY (
    copy_id INT PRIMARY KEY AUTO_INCREMENT,

    book_id INT,
    branch_id INT,

    status VARCHAR(30),

    FOREIGN KEY (book_id)
    REFERENCES BOOK(book_id),

    FOREIGN KEY (branch_id)
    REFERENCES BRANCH(branch_id)
);

-- TRANSACTION TABLE
CREATE TABLE TRANSACTION (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,

    user_id INT,
    copy_id INT,

    issue_date DATE,
    due_date DATE,
    return_date DATE,

    status VARCHAR(30),

    FOREIGN KEY (user_id)
    REFERENCES USER(user_id),

    FOREIGN KEY (copy_id)
    REFERENCES BOOK_COPY(copy_id)
);

-- RESERVATION TABLE
CREATE TABLE RESERVATION (
    reservation_id INT PRIMARY KEY AUTO_INCREMENT,

    user_id INT,
    book_id INT,

    reservation_date DATE,
    status VARCHAR(30),

    FOREIGN KEY (user_id)
    REFERENCES USER(user_id),

    FOREIGN KEY (book_id)
    REFERENCES BOOK(book_id)
);

-- FINE TABLE
CREATE TABLE FINE (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,

    transaction_id INT,
    amount DECIMAL(10,2),

    payment_status VARCHAR(30),

    FOREIGN KEY (transaction_id)
    REFERENCES TRANSACTION(transaction_id)
);

-- PAYMENT TABLE
CREATE TABLE PAYMENT (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,

    fine_id INT,
    amount DECIMAL(10,2),

    payment_date DATE,
    method VARCHAR(50),

    FOREIGN KEY (fine_id)
    REFERENCES FINE(fine_id)
);

-- EBOOK TABLE
CREATE TABLE EBOOK (
    ebook_id INT PRIMARY KEY AUTO_INCREMENT,

    book_id INT,
    file_url VARCHAR(255),
    access_level VARCHAR(50),

    FOREIGN KEY (book_id)
    REFERENCES BOOK(book_id)
);

-- ACTIVITY_LOG TABLE
CREATE TABLE ACTIVITY_LOG (
    log_id INT PRIMARY KEY AUTO_INCREMENT,

    user_id INT,
    action VARCHAR(255),

    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES USER(user_id)
);