# MySQL Numeric Functions

## Overview
**Numeric functions** in MySQL are built-in functions that accept numeric values, perform mathematical operations on them, and return numeric results. They are commonly used in `SELECT` statements, `WHERE` clauses, `ORDER BY` clauses, and `UPDATE` queries for calculations, rounding, and data formatting.

---

## Categories of MySQL Numeric Functions

### 1. Rounding & Truncation Functions
| Function | Description | Example | Output |
| :--- | :--- | :--- | :--- |
| `ROUND(x, d)` | Rounds `x` to `d` decimal places (defaults to `0` if `d` is omitted). | `ROUND(12.345, 2)` | `12.35` |
| `CEIL(x)` / `CEILING(x)` | Returns the smallest integer greater than or equal to `x`. | `CEIL(12.1)` | `13` |
| `FLOOR(x)` | Returns the largest integer less than or equal to `x`. | `FLOOR(12.9)` | `12` |
| `TRUNCATE(x, d)` | Truncates `x` to `d` decimal places without rounding. | `TRUNCATE(12.349, 2)` | `12.34` |

---

### 2. Sign & Absolute Value Functions
| Function | Description | Example | Output |
| :--- | :--- | :--- | :--- |
| `ABS(x)` | Returns the absolute (non-negative) value of `x`. | `ABS(-25)` | `25` |
| `SIGN(x)` | Returns `-1` for negative, `0` for zero, and `1` for positive `x`. | `SIGN(-10)` | `-1` |

---

### 3. Power, Root & Remainder Functions
| Function | Description | Example | Output |
| :--- | :--- | :--- | :--- |
| `POW(x, y)` / `POWER(x, y)` | Returns `x` raised to the power of `y`. | `POW(2, 3)` | `8` |
| `SQRT(x)` | Returns the square root of `x` (returns `NULL` if `x < 0`). | `SQRT(16)` | `4` |
| `MOD(x, y)` | Returns the remainder of `x` divided by `y` (same as `x % y`). | `MOD(10, 3)` | `1` |
| `DIV` | Integer division operator (returns the integer quotient). | `10 DIV 3` | `3` |

---

### 4. Logarithmic & Exponential Functions
| Function | Description | Example | Output |
| :--- | :--- | :--- | :--- |
| `EXP(x)` | Returns `e` raised to the power of `x`. | `EXP(1)` | `2.71828...` |
| `LN(x)` | Returns the natural logarithm (base `e`) of `x`. | `LN(10)` | `2.30258...` |
| `LOG(x)` | Same as `LN(x)` (natural log), or `LOG(b, x)` for base `b`. | `LOG(2, 8)` | `3` |
| `LOG10(x)` | Returns the base-10 logarithm of `x`. | `LOG10(100)` | `2` |
| `LOG2(x)` | Returns the base-2 logarithm of `x`. | `LOG2(8)` | `3` |

---

### 5. Random & Constant Functions
| Function | Description | Example | Output |
| :--- | :--- | :--- | :--- |
| `RAND()` | Returns a random floating-point value in the range `[0, 1)`. | `RAND()` | `0.48291...` |
| `PI()` | Returns the value of π (pi). | `PI()` | `3.141593` |

---

### 6. Trigonometric Functions
| Function | Description | Example | Output |
| :--- | :--- | :--- | :--- |
| `SIN(x)` | Returns the sine of `x` (where `x` is in radians). | `SIN(0)` | `0` |
| `COS(x)` | Returns the cosine of `x` (where `x` is in radians). | `COS(0)` | `1` |
| `TAN(x)` | Returns the tangent of `x` (where `x` is in radians). | `TAN(0)` | `0` |
| `RADIANS(x)` | Converts degrees `x` to radians. | `RADIANS(180)` | `3.14159...` |
| `DEGREES(x)` | Converts radians `x` to degrees. | `DEGREES(PI())` | `180` |

---

### 7. Comparison & Aggregation Helpers
| Function | Description | Example | Output |
| :--- | :--- | :--- | :--- |
| `GREATEST(x1, x2, ...)` | Returns the largest value from the argument list. | `GREATEST(10, 25, 5)` | `25` |
| `LEAST(x1, x2, ...)` | Returns the smallest value from the argument list. | `LEAST(10, 25, 5)` | `5` |

---

## Files in This Repository
- `README.md` — Theory and reference for MySQL numeric functions.
- `numeric_functions.sql` — Practical SQL queries demonstrating each function.
