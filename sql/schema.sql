-- TechNova Inc. — Employee Attrition Analysis
-- Schema for the IBM HR Analytics Employee Attrition dataset (~1,470 rows)
-- Dialect: PostgreSQL (works with minor tweaks on MySQL/SQLite)

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    employee_number          INTEGER PRIMARY KEY,
    age                      INTEGER NOT NULL,
    attrition                VARCHAR(3) NOT NULL CHECK (attrition IN ('Yes','No')),
    business_travel          VARCHAR(20),
    daily_rate               INTEGER,
    department               VARCHAR(50),
    distance_from_home       INTEGER,
    education                INTEGER,         -- 1=Below College ... 5=Doctor
    education_field          VARCHAR(50),
    employee_count           INTEGER,         -- constant = 1
    environment_satisfaction INTEGER,         -- 1..4
    gender                   VARCHAR(10),
    hourly_rate              INTEGER,
    job_involvement          INTEGER,         -- 1..4
    job_level                INTEGER,         -- 1..5
    job_role                 VARCHAR(50),
    job_satisfaction         INTEGER,         -- 1..4
    marital_status           VARCHAR(20),
    monthly_income           INTEGER,
    monthly_rate             INTEGER,
    num_companies_worked     INTEGER,
    over_18                  VARCHAR(1),      -- constant = Y
    over_time                VARCHAR(3) CHECK (over_time IN ('Yes','No')),
    percent_salary_hike      INTEGER,
    performance_rating       INTEGER,         -- 3..4
    relationship_satisfaction INTEGER,        -- 1..4
    standard_hours           INTEGER,         -- constant = 80
    stock_option_level       INTEGER,         -- 0..3
    total_working_years      INTEGER,
    training_times_last_year INTEGER,
    work_life_balance        INTEGER,         -- 1..4
    years_at_company         INTEGER,
    years_in_current_role    INTEGER,
    years_since_last_promotion INTEGER,
    years_with_curr_manager  INTEGER
);

-- Helpful indexes for analytical queries
CREATE INDEX idx_employees_department ON employees(department);
CREATE INDEX idx_employees_attrition  ON employees(attrition);
CREATE INDEX idx_employees_overtime   ON employees(over_time);
CREATE INDEX idx_employees_job_role   ON employees(job_role);

-- Load instructions (PostgreSQL):
-- \copy employees FROM 'WA_Fn-UseC_-HR-Employee-Attrition.csv' WITH (FORMAT csv, HEADER true);
