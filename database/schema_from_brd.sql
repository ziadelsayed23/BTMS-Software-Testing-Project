-- BTMS database schema
-- Source: FinalTaskDB BRD, normalized into executable MySQL DDL.
-- Target: MySQL 8.0+ (review against the exact environment before execution).
-- Note: Trigger/business-rule logic is not included in this schema-only script.

CREATE DATABASE IF NOT EXISTS btms_db;
USE btms_db;

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL
);

CREATE TABLE Accounts (
    account_number INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    account_type ENUM('Savings', 'Current', 'Wallet') NOT NULL,
    balance DECIMAL(15,2) NOT NULL,
    CONSTRAINT chk_accounts_balance_nonnegative CHECK (balance >= 0),
    CONSTRAINT fk_accounts_customer
        FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Transaction_Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    sender_account INT NOT NULL,
    receiver_account INT NULL,
    category_id INT NULL,
    transaction_type ENUM('Deposit', 'Withdrawal', 'Transfer', 'Bill Payment') NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    transaction_status ENUM('Success', 'Failed', 'Pending') NOT NULL DEFAULT 'Pending',
    transaction_date DATE NOT NULL,
    CONSTRAINT chk_transactions_amount_positive CHECK (amount > 0),
    CONSTRAINT fk_transactions_sender
        FOREIGN KEY (sender_account) REFERENCES Accounts(account_number),
    CONSTRAINT fk_transactions_receiver
        FOREIGN KEY (receiver_account) REFERENCES Accounts(account_number),
    CONSTRAINT fk_transactions_category
        FOREIGN KEY (category_id) REFERENCES Transaction_Categories(category_id)
);

CREATE TABLE Fees (
    fee_id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_id INT NOT NULL,
    fee_type ENUM('Transfer Fee', 'Failed Transaction Fee', 'Over Limit Fee') NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    CONSTRAINT chk_fees_amount_positive CHECK (amount > 0),
    CONSTRAINT fk_fees_transaction
        FOREIGN KEY (transaction_id) REFERENCES Transactions(transaction_id)
);

CREATE TABLE Branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NULL
);

CREATE TABLE Employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    branch_id INT NOT NULL,
    CONSTRAINT fk_employees_branch
        FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);
