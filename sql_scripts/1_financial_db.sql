-- 1. إنشاء قاعدة البيانات المالية المتوافقة مع السيرفر الحالي
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'financial_management_db')
BEGIN
    CREATE DATABASE financial_management_db;
END;
GO

USE financial_management_db;
GO

-- 2. جدول الإيرادات والمبيعات (Revenue & Sales)
CREATE TABLE revenue (
    revenue_id INT IDENTITY(1,1) PRIMARY KEY,
    category VARCHAR(100) NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
    transaction_date DATE NOT NULL
);

-- 3. جدول المصروفات والتكاليف (Expenses & Costs)
CREATE TABLE expenses (
    expense_id INT IDENTITY(1,1) PRIMARY KEY,
    expense_type VARCHAR(100) NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
    transaction_date DATE NOT NULL
);

-- 4. جدول الحسابات المستحقة / الذمم المدينة (Accounts Receivable)
CREATE TABLE accounts_receivable (
    invoice_id INT IDENTITY(1,1) PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    amount_due DECIMAL(15, 2) NOT NULL,
    due_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL
);
GO

-- 5. ضخ بيانات المحاكاة المالية
INSERT INTO revenue (category, amount, transaction_date) VALUES 
('Product Sales', 55000.00, '2026-07-01'),
('Service Fees', 12000.00, '2026-07-05'),
('Product Sales', 62000.00, '2026-07-12'),
('Software Licenses', 25000.00, '2026-07-18'),
('Service Fees', 15000.00, '2026-07-22');

INSERT INTO expenses (expense_type, amount, transaction_date) VALUES 
('COGS', 35000.00, '2026-07-02'),
('Marketing', 8000.00, '2026-07-06'),
('Salaries', 22000.00, '2026-07-15'),
('COGS', 41000.00, '2026-07-19'),
('Rent & Utilities', 5000.00, '2026-07-20');

INSERT INTO accounts_receivable (customer_name, amount_due, due_date, status) VALUES 
('Alpha Corp', 15000.00, '2026-08-05', 'Unpaid'),
('Beta Ltd', 8500.00, '2026-07-20', 'Overdue'),
('Gamma Inc', 12000.00, '2026-08-12', 'Unpaid');
GO
