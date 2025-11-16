DROP TABLE IF EXISTS rental_payments CASCADE;
DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS rentals CASCADE;
DROP TABLE IF EXISTS cars CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS branches CASCADE;
DROP TABLE IF EXISTS customers CASCADE;


CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL
);


CREATE TABLE branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    branch_id INT NOT NULL,
    manager_id INT NULL,
    CONSTRAINT fk_employee_branch
        FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_employee_manager
        FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
        ON DELETE SET NULL
);

CREATE TABLE cars (
    car_id SERIAL PRIMARY KEY,
    model VARCHAR(100) NOT NULL,
    registration_number VARCHAR(50) NOT NULL UNIQUE,
    status VARCHAR(20) NOT NULL DEFAULT 'available'
        CHECK (status IN ('available', 'rented', 'maintenance')),
    branch_id INT NOT NULL,
    CONSTRAINT fk_car_branch
        FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
        ON DELETE CASCADE
);


CREATE TABLE rentals (
    rental_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    car_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    total_amount NUMERIC(10,2) DEFAULT 0 CHECK (total_amount >= 0),

    CONSTRAINT fk_rental_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_rental_car
        FOREIGN KEY (car_id) REFERENCES cars(car_id)
        ON DELETE CASCADE
);


CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    payment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    amount NUMERIC(10,2) NOT NULL CHECK (amount > 0)
);


CREATE TABLE rental_payments (
    rental_id INT NOT NULL,
    payment_id INT NOT NULL,

    PRIMARY KEY (rental_id, payment_id),

    CONSTRAINT fk_rp_rental
        FOREIGN KEY (rental_id) REFERENCES rentals(rental_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_rp_payment
        FOREIGN KEY (payment_id) REFERENCES payments(payment_id)
        ON DELETE CASCADE
);


