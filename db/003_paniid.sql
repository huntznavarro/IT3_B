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




CREATE TABLE IF NOT EXISTS assignment(

    assignment_id INT AUTO_INCREMENT PRIMARY KEY,

    agent_id INT NOT NULL,
    baranggay_id INT NOT NULL,

    -- what the agent does and when
    shift_name ENUM('morning','afternoon','night','whole_day') NOT NULL,
    shift_start_time TIME NOT NULL,
    shift_end_time TIME NOT NULL,

    assigned_by_manager VARCHAR(100) NOT NULL,

    assignment_date TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    -- NULL = still assigned
    assignment_end_date TIMESTAMP NULL
        DEFAULT NULL,

    assignment_status ENUM('active','completed','cancelled') NOT NULL
        DEFAULT 'active',

    assignment_remarks VARCHAR(255) NULL,
    assignment_cancel_reason VARCHAR(255) NULL,

    assignment_updated_at TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    -- helper column: holds agent_id only while the assignment is active,
    -- otherwise NULL. The unique key below then blocks a 2nd active
    -- assignment for the same agent.
    active_agent_id INT
        GENERATED ALWAYS AS (
            IF(assignment_status = 'active', agent_id, NULL)
        ) VIRTUAL,

    CONSTRAINT uq_one_active_assignment UNIQUE (active_agent_id),

    CONSTRAINT fk_assignment_agent
        FOREIGN KEY (agent_id)
        REFERENCES agent(agent_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_assignment_baranggay
        FOREIGN KEY (baranggay_id)
        REFERENCES baranggay(baranggay_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT

)ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_general_ci;


