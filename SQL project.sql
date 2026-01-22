-- Create Database
CREATE DATABASE motor_insurances;
USE motor_insurances;

-- Users Table

CREATE TABLE mi_user (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_type ENUM('Admin','UnderWriter','OperationalUser','Broker','SalesAgent','Customer') NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100),
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(50),
    password_hash VARCHAR(255) NOT NULL,
    status ENUM('active','inactive') DEFAULT 'active',
    added_on DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Sample Data
INSERT INTO mi_user (user_type, first_name, last_name, email, phone, password_hash) VALUES
('Broker','Arvind','Mehta','arvind.mehta@example.com','9011111111','hashA'),
('Broker','Deepak','Nair','deepak.nair@example.com','9022222222','hashB'),
('Broker','Sunil','Iyer','sunil.iyer@example.com','9033333333','hashC'),
('SalesAgent','Priya','Rao','priya.rao@example.com','9044444444','hashD'),
('SalesAgent','Rahul','Das','rahul.das@example.com','9055555555','hashE'),
('Customer','Karthik','Shenoy','karthik.shenoy@example.com','9066666666','hashF'),
('Customer','Sneha','Menon','sneha.menon@example.com','9077777777','hashG'),
('Customer','Ajay','Varma','ajay.varma@example.com','9088888888','hashH'),
('Customer','Divya','Pillai','divya.pillai@example.com','9099999999','hashI'),
('Admin','System','Admin','admin@motorins.com','9000000000','admin@123');
select*from mi_broker;
-- Broker Table

CREATE TABLE mi_broker (
    broker_id INT AUTO_INCREMENT PRIMARY KEY,
    broker_user_id INT NOT NULL,
    broker_org_name VARCHAR(200),
    prepaid_balance DECIMAL(12,2) DEFAULT 0.00,
    status ENUM('active','inactive') DEFAULT 'active',
    added_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (broker_user_id) REFERENCES mi_user(user_id)
);

INSERT INTO mi_broker (broker_user_id, broker_org_name, prepaid_balance) VALUES
(1,'Arvind Insurance Pvt Ltd',40000.00),
(2,'Deepak Financial Services',55000.00),
(3,'Sunil Risk Advisors',30000.00);

-- Vehicle Table

CREATE TABLE mi_vehicle (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    make VARCHAR(100) NOT NULL,
    model VARCHAR(100) NOT NULL,
    body_type VARCHAR(50),
    category ENUM('Private','Commercial','Taxi','Motorcycle','Sports') NOT NULL,
    color VARCHAR(50),
    manufacture_year YEAR,
    reg_no VARCHAR(50) UNIQUE
);

INSERT INTO mi_vehicle (make, model, body_type, category, color, manufacture_year, reg_no) VALUES
('Hyundai','Creta','SUV','Private','White',2021,'KA01ZX1234'),
('Honda','City','Sedan','Private','Blue',2019,'MH02LM5678'),
('Tata','Altroz','Hatchback','Private','Red',2020,'DL03PQ9876'),
('Toyota','Fortuner','SUV','Commercial','Black',2022,'GJ04XY3344'),
('Maruti','Dzire','Sedan','Taxi','Silver',2018,'TN05UV5566'),
('Mahindra','Thar','SUV','Private','Green',2021,'AP06WX7788'),
('Kia','Seltos','SUV','Commercial','Grey',2020,'RJ07ST4455'),
('Royal Enfield','Classic 350','Motorcycle','Motorcycle','Black',2022,'UP08MN2233');
select*from mi_product;
-- Product Table

CREATE TABLE mi_product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_code VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(120) NOT NULL,
    base_rate DECIMAL(6,4),
    description TEXT,
    status ENUM('active','inactive') DEFAULT 'active',
    added_on DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO mi_product (product_code, product_name, base_rate, description) VALUES
('COMP','Comprehensive Cover',0.0325,'Wide protection for vehicle & passengers'),
('TPL','Third Party Liability',0.0150,'Covers third party damages only'),
('BASIC','Basic Cover',0.0200,'Low-cost limited cover'),
('DELUXE','Deluxe Plan',0.0420,'Premium coverage with add-ons');

-- Quote Table
CREATE TABLE mi_quote (
    quote_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    broker_id INT,
    product_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    sum_insured DECIMAL(14,2) NOT NULL,
    premium_base DECIMAL(14,2),
    tax_amount DECIMAL(14,2),
    premium_final DECIMAL(14,2),
    currency VARCHAR(10) DEFAULT 'INR',
    status ENUM('QUOTE','PENDING_PAYMENT','PAID') DEFAULT 'QUOTE',
    created_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES mi_user(user_id),
    FOREIGN KEY (broker_id) REFERENCES mi_broker(broker_id),
    FOREIGN KEY (product_id) REFERENCES mi_product(product_id),
    FOREIGN KEY (vehicle_id) REFERENCES mi_vehicle(vehicle_id)
);

INSERT INTO mi_quote (user_id, broker_id, product_id, vehicle_id, sum_insured, premium_base, tax_amount, premium_final, status) VALUES
(6,1,1,1,750000,22000,3960,25960,'PAID'),
(7,2,2,2,400000,6000,1080,7080,'PAID'),
(8,3,3,3,550000,12000,2160,14160,'QUOTE'),
(9,1,4,4,900000,35000,6300,41300,'PENDING_PAYMENT'),
(6,2,1,5,300000,9500,1710,11210,'PAID'),
(7,3,4,6,650000,28000,5040,33040,'PAID'),
(8,1,2,7,820000,11500,2070,13570,'QUOTE'),
(9,2,1,8,250000,7000,1260,8260,'PAID');
select*from mi_quote;
-- Policy Table
CREATE TABLE mi_policy (
    policy_id INT AUTO_INCREMENT PRIMARY KEY,
    quote_id INT NOT NULL,
    policy_no VARCHAR(50) UNIQUE NOT NULL,
    inception_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    status ENUM('ACTIVE','EXPIRED','CANCELLED') DEFAULT 'ACTIVE',
    issued_on DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (quote_id) REFERENCES mi_quote(quote_id)
);

INSERT INTO mi_policy (quote_id, policy_no, inception_date, expiry_date, status) VALUES
(1,'MI-2025-0001','2025-01-10','2026-01-10','ACTIVE'),
(2,'MI-2025-0002','2025-02-20','2026-02-20','ACTIVE'),
(5,'MI-2025-0003','2025-03-15','2026-03-15','ACTIVE'),
(6,'MI-2025-0004','2025-04-05','2026-04-05','ACTIVE'),
(8,'MI-2025-0005','2025-05-25','2026-05-25','ACTIVE');
select*from mi_policy;

-- QUERIES (DML, Joins, Aggregation, Subqueries, Advanced)

-- DML
UPDATE mi_broker SET prepaid_balance = prepaid_balance - 5000 WHERE broker_id=1;
DELETE FROM mi_user WHERE status='inactive';

-- Basic Queries
SELECT first_name, last_name, email FROM mi_user WHERE user_type='Customer';
SELECT make, model, manufacture_year FROM mi_vehicle;

-- Aggregation
SELECT SUM(premium_final) AS total_premium FROM mi_quote WHERE status='PAID';
SELECT product_id, COUNT(*) AS total_policies FROM mi_quote GROUP BY product_id;

-- Joins
SELECT pol.policy_no, u.first_name, v.make, pr.product_name, pol.status
FROM mi_policy pol
JOIN mi_quote q ON pol.quote_id=q.quote_id
JOIN mi_user u ON q.user_id=u.user_id
JOIN mi_vehicle v ON q.vehicle_id=v.vehicle_id
JOIN mi_product pr ON q.product_id=pr.product_id;

-- Subquery
SELECT quote_id, premium_final
FROM mi_quote
WHERE premium_final > (SELECT AVG(premium_final) FROM mi_quote);

-- Advanced SQL
SELECT u.user_id, u.first_name, COUNT(*) AS policy_count
FROM mi_user u
JOIN mi_quote q ON u.user_id=q.user_id
JOIN mi_policy p ON q.quote_id=p.quote_id
WHERE p.status='ACTIVE'
GROUP BY u.user_id
HAVING COUNT(*)>1;

-- Indexing
CREATE INDEX idx_quote_status ON mi_quote(status);
CREATE INDEX idx_vehicle_make ON mi_vehicle(make);

-- Normalization Note

-- DCL Commands
CREATE USER 'ins_user'@'localhost' IDENTIFIED BY 'password123';
GRANT SELECT, INSERT, UPDATE ON motor_insurances.* TO 'ins_user'@'localhost';

-- Transactions & ACID
START TRANSACTION;
UPDATE mi_broker SET prepaid_balance = prepaid_balance - 10000 WHERE broker_id=2;
UPDATE mi_quote SET status='PAID' WHERE quote_id=4;
COMMIT;

-- Stored Procedure Example
DELIMITER $$
CREATE PROCEDURE GetCustomerPolicies(IN cust_id INT)
BEGIN
    SELECT pol.policy_no, pol.inception_date, pol.expiry_date, pol.status
    FROM mi_policy pol
    JOIN mi_quote q ON pol.quote_id=q.quote_id
    WHERE q.user_id=cust_id;
END $$
DELIMITER ;

-- View Example
CREATE VIEW vw_active_policies AS
SELECT pol.policy_no, u.first_name, v.make, pr.product_name, pol.expiry_date
FROM mi_policy pol
JOIN mi_quote q ON pol.quote_id=q.quote_id
JOIN mi_user u ON q.user_id=u.user_id
JOIN mi_vehicle v ON q.vehicle_id=v.vehicle_id
JOIN mi_product pr ON q.product_id=pr.product_id
WHERE pol.status='ACTIVE';

-- Trigger Example
DELIMITER $$
CREATE TRIGGER trg_update_broker_balance
AFTER INSERT ON mi_quote
FOR EACH ROW
BEGIN
    IF NEW.status='PAID' AND NEW.broker_id IS NOT NULL THEN
        UPDATE mi_broker
        SET prepaid_balance = prepaid_balance - NEW.premium_final
        WHERE broker_id=NEW.broker_id;
    END IF;
END $$
DELIMITER ;

-- Window Function Example
SELECT quote_id, user_id, premium_final,
       RANK() OVER (ORDER BY premium_final DESC) AS premium_rank
FROM mi_quote;

-- Show all tables
SHOW TABLES;

SELECT u.user_id, u.first_name, COUNT(p.policy_id) AS total_policies
	FROM mi_user u
	JOIN mi_quote q ON u.user_id=q.user_id
	JOIN mi_policy p ON q.quote_id=p.quote_id
	GROUP BY u.user_id
	HAVING COUNT(p.policy_id) > 1;