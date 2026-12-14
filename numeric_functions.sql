-- ============================================================
-- DAY 15: MySQL Numeric Functions - Practical Queries
-- ============================================================

-- 1. Rounding & Truncation Functions
SELECT ROUND(12.345, 2)     AS round_2_decimals;   -- 12.35
SELECT ROUND(12.345)        AS round_integer;      -- 12
SELECT CEIL(12.1)           AS ceil_val;           -- 13
SELECT CEILING(-12.1)       AS ceiling_neg;        -- -12
SELECT FLOOR(12.9)          AS floor_val;          -- 12
SELECT FLOOR(-12.9)         AS floor_neg;          -- -13
SELECT TRUNCATE(12.349, 2)  AS truncate_val;       -- 12.34

-- 2. Sign & Absolute Value
SELECT ABS(-25)             AS abs_neg;            -- 25
SELECT ABS(25)              AS abs_pos;            -- 25
SELECT SIGN(-10)            AS sign_neg;           -- -1
SELECT SIGN(0)              AS sign_zero;          -- 0
SELECT SIGN(10)             AS sign_pos;           -- 1

-- 3. Power, Square Root & Remainder
SELECT POW(2, 3)            AS pow_val;            -- 8
SELECT POWER(5, 2)          AS power_val;          -- 25
SELECT SQRT(16)             AS sqrt_val;           -- 4
SELECT MOD(10, 3)           AS mod_val;            -- 1
SELECT 10 % 3               AS percent_mod;        -- 1
SELECT 10 DIV 3             AS int_div;            -- 3

-- 4. Logarithmic & Exponential Functions
SELECT EXP(1)               AS exp_1;              -- 2.71828...
SELECT LN(10)               AS ln_10;              -- 2.30258...
SELECT LOG(2, 8)            AS log_base_2;         -- 3
SELECT LOG10(100)           AS log_base_10;        -- 2
SELECT LOG2(8)              AS log2_val;           -- 3

-- 5. Random & Constant Functions
SELECT PI()                 AS pi_val;             -- 3.141593
SELECT RAND()               AS random_0_to_1;      -- random float in [0, 1)
SELECT FLOOR(RAND() * 100) + 1 AS random_1_to_100; -- random integer 1..100

-- 6. Trigonometric Functions
SELECT RADIANS(180)         AS rad_180;            -- 3.14159...
SELECT DEGREES(PI())        AS deg_pi;             -- 180
SELECT SIN(RADIANS(30))     AS sin_30;             -- 0.5
SELECT COS(RADIANS(60))     AS cos_60;             -- 0.5
SELECT TAN(RADIANS(45))     AS tan_45;             -- 1

-- 7. Greatest & Least
SELECT GREATEST(10, 25, 5, 18) AS greatest_val;    -- 25
SELECT LEAST(10, 25, 5, 18)    AS least_val;       -- 5

-- ============================================================
-- Example Table Usage
-- ============================================================
CREATE DATABASE IF NOT EXISTS day15_numeric;
USE day15_numeric;

CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    price DECIMAL(10, 2),
    discount_pct DECIMAL(5, 2)
);

INSERT INTO products (name, price, discount_pct) VALUES
('Laptop', 54999.75, 12.50),
('Mouse', 799.49, 5.00),
('Keyboard', 1499.99, 10.00);

SELECT
    name,
    price,
    discount_pct,
    ROUND(price - (price * discount_pct / 100), 2) AS final_price,
    CEIL(price) AS ceiling_price,
    FLOOR(price) AS floor_price
FROM products;
