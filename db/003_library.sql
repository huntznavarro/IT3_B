CREATE TABLE IF NOT EXISTS agent(

    agent_id INT PRIMARY KEY AUTO_INCREMENT,

    agent_code VARCHAR(20) NOT NULL UNIQUE,

    agent_first_name VARCHAR(50) NOT NULL,
    agent_middle_name VARCHAR(50) NULL,
    agent_last_name VARCHAR(50) NOT NULL,

    agent_position VARCHAR(50) NOT NULL,
    agent_contact_number VARCHAR(15) NOT NULL,
    agent_email VARCHAR(100) NULL,
    agent_address VARCHAR(150) NULL,

    agent_status ENUM('available','assigned','on_leave','inactive') NOT NULL
        DEFAULT 'available',

    agent_created_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,


)ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_general_ci;


CREATE TABLE IF NOT EXISTS baranggay(

    baranggay_id INT PRIMARY KEY AUTO_INCREMENT,

    baranggay_name VARCHAR(50) NOT NULL UNIQUE,
    baranggay_location VARCHAR(100) NOT NULL,
    area_description VARCHAR(100) NOT NULL,

    baranggay_captain VARCHAR(100) NULL,
    baranggay_contact_number VARCHAR(15) NULL,

    baranggay_created_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,


)ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_general_ci;



CREATE TABLE IF NOT EXISTS borrow(

    borrow_id INT AUTO_INCREMENT PRIMARY KEY,


    student_id INT NOT NULL,
    book_id INT NOT NULL,

    -- borrow timestamp not null by default
    Borrow_date TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

        -- borrow return timestamp null by default
        borrow_return_date TIMESTAMP NULL
        DEFAULT NULL,


        -- borrow

        CONSTRAINT fk-borrow_student
        FOREIGN KEY (student_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,


        CONSTRAINT fk_borrow_book
        FOREIGN KEY (book_id)
        REFERENCES books(book_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT

)ENGINE=innoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_general_ci;

--Insert statement#1



    INSERT INTO students(
        student_first_name,
        student_last_name,
        student_course

    ) VALUES

    ('HUNTZ RENDEVER','NAVARRO','BSIT'),
    ('BON GABRIEL','NAVARRO','BSMT'),
    ('REB','NAVARRO','BSCRIM'),
    ('CHRIS','SOLAR','COMSCI');
-- Insert statement #2: Insert books


INSERT INTO BOOKS(
    book_title,
    book_author,
    book-category

) VALUES
    ('NOLI ME TANGERE','JOSE RIZAL','HISTORICAL FICTION'),
    ('EL FILIBUSTERSIMO','JOSE RIZAL','HISTORICAL FICTION'),
    ('FLORANTE AT LAURA','FRANCISCO BALAGTAS','FICTION');


    --Insert statement #3 Insert borrow
    INSERT INTO borrow(
        student_id,
        book_id


    ) VALUES
        (1, 2),
        (2,1),
        (2, 3);


CREATE TABLE IF NOT EXISTS students(

    student_id INT PRIMARY KEY AUTO_INCREMENT,

    student_first_name VARCHAR(50) NOT NULL,
    student_last_name VARCHAR(50) NOT NULL,

    student_course VARCHAR(50) NOT NULL,

    student_created_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP

)ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_general_ci;


CREATE TABLE IF NOT EXISTS books(

    book_id INT PRIMARY KEY AUTO_INCREMENT,

    book_title VARCHAR(50) NOT NULL,
    book_author VARCHAR(50) NOT NULL,
    book_category VARCHAR(50) NOT NULL,

    book_created_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP

)ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_general_ci;


CREATE TABLE IF NOT EXISTS borrow(

    borrow_id INT AUTO_INCREMENT PRIMARY KEY,

    student_id INT NOT NULL,
    book_id INT NOT NULL,

    -- borrow timestamp not null by default
    Borrow_date TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    -- borrow return timestamp null by default
    borrow_return_date TIMESTAMP NULL
        DEFAULT NULL,

    -- borrow

    CONSTRAINT fk_borrow_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_borrow_book
        FOREIGN KEY (book_id)
        REFERENCES books(book_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT

)ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_general_ci;


-- Insert statement #1

INSERT INTO students(
    student_first_name,
    student_last_name,
    student_course

) VALUES

    ('HUNTZ RENDEVER','NAVARRO','BSIT'),
    ('BON GABRIEL','NAVARRO','BSMT'),
    ('REB','NAVARRO','BSCRIM'),
    ('CHRIS','SOLAR','COMSCI');


-- Insert statement #2: Insert books

INSERT INTO books(
    book_title,
    book_author,
    book_category

) VALUES

    ('NOLI ME TANGERE','JOSE RIZAL','HISTORICAL FICTION'),
    ('EL FILIBUSTERSIMO','JOSE RIZAL','HISTORICAL FICTION'),
    ('FLORANTE AT LAURA','FRANCISCO BALAGTAS','FICTION');


-- Insert statement #3: Insert borrow

INSERT INTO borrow(
    student_id,
    book_id

) VALUES

    (1, 2),
    (2, 1),
    (2, 3);
