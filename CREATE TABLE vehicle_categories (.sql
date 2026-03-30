CREATE TABLE vehicle_categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name ENUM('CAR','TRUCK','BUS','3_WHEELER') NOT NULL
) ENGINE=InnoDB;


CREATE TABLE vehicles (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    registration_no VARCHAR(50) UNIQUE NOT NULL,
    engine_no VARCHAR(50),
    chassis_no VARCHAR(50),
    brand VARCHAR(50),
    model VARCHAR(50),
    purchase_date DATE,
    purchase_price DECIMAL(14,2),
    odometer_km INT DEFAULT 0,
    status ENUM('ACTIVE','INACTIVE','SOLD') DEFAULT 'ACTIVE',
    FOREIGN KEY (category_id) REFERENCES vehicle_categories(category_id)
) ENGINE=InnoDB;


CREATE TABLE drivers (
    driver_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    license_no VARCHAR(50),
    phone VARCHAR(20),
    join_date DATE,
    salary DECIMAL(12,2),
    status ENUM('ACTIVE','INACTIVE') DEFAULT 'ACTIVE'
) ENGINE=InnoDB;


CREATE TABLE trips (
    trip_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT NOT NULL,
    driver_id INT,
    trip_date DATE,
    start_km INT,
    end_km INT,
    income_amount DECIMAL(14,2),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id),
    FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
) ENGINE=InnoDB;


CREATE TABLE maintenance_jobs (
    job_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT NOT NULL,
    service_date DATE,
    service_type ENUM('REGULAR','REPAIR','ACCIDENT'),
    workshop VARCHAR(100),
    odometer_km INT,
    total_cost DECIMAL(14,2),
    remarks VARCHAR(255),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
) ENGINE=InnoDB;

CREATE TABLE maintenance_parts (
    part_id INT AUTO_INCREMENT PRIMARY KEY,
    job_id INT NOT NULL,
    part_name VARCHAR(100),
    quantity INT,
    unit_cost DECIMAL(12,2),
    total_cost DECIMAL(12,2),
    FOREIGN KEY (job_id) REFERENCES maintenance_jobs(job_id)
) ENGINE=InnoDB;


CREATE TABLE fuel_logs (
    fuel_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT NOT NULL,
    fuel_date DATE,
    fuel_type ENUM('PETROL','DIESEL','CNG','ELECTRIC'),
    quantity DECIMAL(10,2),
    cost DECIMAL(12,2),
    odometer_km INT,
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
) ENGINE=InnoDB;

CREATE TABLE expenses (
    expense_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT,
    expense_date DATE,
    expense_type ENUM(
        'FUEL','MAINTENANCE','DRIVER_SALARY',
        'TAX','INSURANCE','PERMIT','OTHER'
    ),
    amount DECIMAL(14,2),
    description VARCHAR(255),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
) ENGINE=InnoDB;


CREATE TABLE vehicle_insurance (
    insurance_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT,
    provider VARCHAR(100),
    policy_no VARCHAR(50),
    start_date DATE,
    end_date DATE,
    premium_amount DECIMAL(14,2),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
) ENGINE=InnoDB;


CREATE TABLE vehicle_tax (
    tax_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT,
    tax_year YEAR,
    amount DECIMAL(12,2),
    payment_date DATE,
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
) ENGINE=InnoDB;







