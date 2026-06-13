-- TechNova Inc. — Attrition Analysis Queries
-- Each query is numbered and corresponds to a section in findings.md

-- ============================================================
-- Q0. Baseline: overall attrition rate and headcount
-- ============================================================
SELECT
    COUNT(*)                                                       AS total_employees,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)             AS attrited,
    ROUND(100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
                  / COUNT(*), 2)                                    AS attrition_rate_pct
FROM employees;

-- ============================================================
-- Q1. Attrition rate by department
-- ============================================================
SELECT
    department,
    COUNT(*)                                                       AS headcount,
    SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)               AS attrited,
    ROUND(100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
                  / COUNT(*), 2)                                    AS attrition_rate_pct
FROM employees
GROUP BY department
ORDER BY attrition_rate_pct DESC;

-- ============================================================
-- Q2. Attrition rate by age group
-- ============================================================
SELECT
    CASE
        WHEN age < 25              THEN '18-24'
        WHEN age BETWEEN 25 AND 34 THEN '25-34'
        WHEN age BETWEEN 35 AND 44 THEN '35-44'
        WHEN age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END                                                            AS age_group,
    COUNT(*)                                                       AS headcount,
    SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)               AS attrited,
    ROUND(100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
                  / COUNT(*), 2)                                    AS attrition_rate_pct
FROM employees
GROUP BY age_group
ORDER BY age_group;

-- ============================================================
-- Q3. Attrition rate by salary band (monthly income)
-- ============================================================
SELECT
    CASE
        WHEN monthly_income < 3000               THEN '01: <3K'
        WHEN monthly_income BETWEEN 3000 AND 5000 THEN '02: 3K-5K'
        WHEN monthly_income BETWEEN 5001 AND 8000 THEN '03: 5K-8K'
        WHEN monthly_income BETWEEN 8001 AND 12000 THEN '04: 8K-12K'
        ELSE '05: 12K+'
    END                                                            AS salary_band,
    COUNT(*)                                                       AS headcount,
    SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)               AS attrited,
    ROUND(100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
                  / COUNT(*), 2)                                    AS attrition_rate_pct
FROM employees
GROUP BY salary_band
ORDER BY salary_band;

-- ============================================================
-- Q4. Attrition rate by overtime status  (the headline finding)
-- ============================================================
SELECT
    over_time,
    COUNT(*)                                                       AS headcount,
    SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)               AS attrited,
    ROUND(100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
                  / COUNT(*), 2)                                    AS attrition_rate_pct
FROM employees
GROUP BY over_time
ORDER BY attrition_rate_pct DESC;

-- ============================================================
-- Q5. Attrition rate by years at company (tenure)
-- ============================================================
SELECT
    CASE
        WHEN years_at_company < 2                 THEN '0-1 yrs'
        WHEN years_at_company BETWEEN 2 AND 5     THEN '2-5 yrs'
        WHEN years_at_company BETWEEN 6 AND 10    THEN '6-10 yrs'
        WHEN years_at_company BETWEEN 11 AND 20   THEN '11-20 yrs'
        ELSE '20+ yrs'
    END                                                            AS tenure_band,
    COUNT(*)                                                       AS headcount,
    SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)               AS attrited,
    ROUND(100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
                  / COUNT(*), 2)                                    AS attrition_rate_pct
FROM employees
GROUP BY tenure_band
ORDER BY tenure_band;

-- ============================================================
-- Q6. Attrition by job role (top offenders)
-- ============================================================
SELECT
    job_role,
    COUNT(*)                                                       AS headcount,
    SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)               AS attrited,
    ROUND(100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
                  / COUNT(*), 2)                                    AS attrition_rate_pct
FROM employees
GROUP BY job_role
ORDER BY attrition_rate_pct DESC;

-- ============================================================
-- Q7. Compounded risk: overtime AND low salary band
-- ============================================================
SELECT
    over_time,
    CASE
        WHEN monthly_income < 3000               THEN '01: <3K'
        WHEN monthly_income BETWEEN 3000 AND 5000 THEN '02: 3K-5K'
        WHEN monthly_income BETWEEN 5001 AND 8000 THEN '03: 5K-8K'
        ELSE '04: 8K+'
    END                                                            AS salary_band,
    COUNT(*)                                                       AS headcount,
    ROUND(100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
                  / COUNT(*), 2)                                    AS attrition_rate_pct
FROM employees
GROUP BY over_time, salary_band
ORDER BY over_time, salary_band;

-- ============================================================
-- Q8. Job satisfaction vs attrition
-- ============================================================
SELECT
    job_satisfaction,
    COUNT(*)                                                       AS headcount,
    ROUND(100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
                  / COUNT(*), 2)                                    AS attrition_rate_pct
FROM employees
GROUP BY job_satisfaction
ORDER BY job_satisfaction;

-- ============================================================
-- Q9. Years since last promotion — career stagnation signal
-- ============================================================
SELECT
    years_since_last_promotion,
    COUNT(*)                                                       AS headcount,
    ROUND(100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
                  / COUNT(*), 2)                                    AS attrition_rate_pct
FROM employees
GROUP BY years_since_last_promotion
ORDER BY years_since_last_promotion;

-- ============================================================
-- Q10. Distance from home buckets
-- ============================================================
SELECT
    CASE
        WHEN distance_from_home <= 5  THEN '0-5 km'
        WHEN distance_from_home <= 15 THEN '6-15 km'
        WHEN distance_from_home <= 25 THEN '16-25 km'
        ELSE '25+ km'
    END                                                            AS distance_band,
    COUNT(*)                                                       AS headcount,
    ROUND(100.0 * SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
                  / COUNT(*), 2)                                    AS attrition_rate_pct
FROM employees
GROUP BY distance_band
ORDER BY distance_band;

-- ============================================================
-- Q11. "At-risk" candidate list — drives the Early-Warning System (Phase 4)
--   Heuristic: overtime = Yes AND (job_satisfaction <= 2 OR years_since_last_promotion >= 3)
--              AND monthly_income < 5000
-- ============================================================
SELECT
    employee_number,
    department,
    job_role,
    age,
    monthly_income,
    job_satisfaction,
    years_at_company,
    years_since_last_promotion,
    over_time
FROM employees
WHERE attrition = 'No'
  AND over_time = 'Yes'
  AND monthly_income < 5000
  AND (job_satisfaction <= 2 OR years_since_last_promotion >= 3)
ORDER BY job_satisfaction, monthly_income;
