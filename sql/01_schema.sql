-- 01_schema.sql
-- The seven tables of the volunteer shift database. Parent tables come first so the foreign keys
-- always point at something that already exists. Rules R2, R5, R6, R7, R8 and R9 live here as keys and
-- CHECK constraints; the CHECKs have no names, so MySQL makes up its own (like signup_chk_2).

CREATE TABLE Coordinator (
    coordinator_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,

    PRIMARY KEY (coordinator_id),
    UNIQUE(email)
);

CREATE TABLE Programme (
    programme_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    coordinator_id INT UNSIGNED NOT NULL,

    PRIMARY KEY (programme_id),
    UNIQUE (name),
    FOREIGN KEY (coordinator_id) REFERENCES Coordinator (coordinator_id)
);

CREATE TABLE Training (
    training_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,

    PRIMARY KEY (training_id),
    UNIQUE (name)
);

CREATE TABLE Volunteer (
    volunteer_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    registered_date DATE NOT NULL DEFAULT (CURRENT_DATE),

    PRIMARY KEY (volunteer_id),
    UNIQUE (email)
);

CREATE TABLE Shift (
    shift_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    programme_id INT UNSIGNED NOT NULL,
    shift_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    location VARCHAR(100) NOT NULL,
    capacity SMALLINT UNSIGNED NOT NULL,
    required_training_id INT UNSIGNED,

    PRIMARY KEY (shift_id),
    CHECK (end_time > start_time),
    CHECK (capacity > 0),
    FOREIGN KEY (programme_id) REFERENCES Programme (programme_id),
    FOREIGN KEY (required_training_id) REFERENCES Training (training_id)
);

CREATE TABLE VolunteerTraining (
    volunteer_id INT UNSIGNED NOT NULL,
    training_id INT UNSIGNED NOT NULL,
    date_completed DATE NOT NULL,

    PRIMARY KEY (volunteer_id, training_id),
    FOREIGN KEY (volunteer_id) REFERENCES Volunteer (volunteer_id),
    FOREIGN KEY (training_id) REFERENCES Training (training_id)
);

CREATE TABLE Signup (
    signup_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    volunteer_id INT UNSIGNED NOT NULL,
    shift_id INT UNSIGNED NOT NULL,
    signup_time DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    status VARCHAR(10) NOT NULL DEFAULT 'waitlisted',
    hours_worked DECIMAL(4, 2),

    PRIMARY KEY (signup_id),
    CHECK (status IN ('confirmed','waitlisted','withdrawn','attended','no_show')),
    CHECK (
        (status = 'attended' AND hours_worked IS NOT NULL AND hours_worked > 0 AND hours_worked <= 24)
        OR (status <> 'attended' AND hours_worked IS NULL)
    ),
    FOREIGN KEY (volunteer_id) REFERENCES Volunteer (volunteer_id),
    FOREIGN KEY (shift_id) REFERENCES Shift (shift_id),
    UNIQUE (volunteer_id, shift_id)
);
