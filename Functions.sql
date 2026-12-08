CREATE DATABASE functions;
USE functions;

#1. Create a function to calculate annual salary. 
DELIMITER //
CREATE FUNCTION annual_salary(p_monthly DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN 
RETURN p_monthly * 12;
END//
DELIMITER ;
SELECT annual_salary(1000) AS SALARY;

# 2. Create a function to calculate bonus at 10%. 
DELIMITER //
CREATE FUNCTION bonus(bon DECIMAL(10,2))
RETURNS DECIMAL (10,2)
DETERMINISTIC
BEGIN
RETURN bon * (10/100);
END//
DELIMITER ;
SELECT bonus(10000) AS BONUS;

# 3. Create a function to calculate salary after a 
# given percentage of increments. 
DELIMITER //
CREATE FUNCTION salary_increment(salary DECIMAL(10,2), percentage DECIMAL(5,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN salary + (salary * percentage / 100);
END //
DELIMITER ;
SELECT salary_increment(30000, 15) AS TOTAL_SALARY;

# 4. Create a function to classify salary as High/Medium/Low. 
DELIMITER //
CREATE FUNCTION classify_salary(salary DECIMAL(10,2))
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    IF salary < 25000 THEN
        RETURN 'Low';
    ELSEIF salary <= 50000 THEN
        RETURN 'Medium';
    ELSE
        RETURN 'High';
    END IF;
END //
DELIMITER ;
SELECT classify_salary(30000);

# 5. Create a function to calculate tax. 
DELIMITER //
CREATE FUNCTION calculate_tax(salary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN salary * 0.05;
END //
DELIMITER ;
SELECT calculate_tax(30000);

# 6. Create a function to calculate the square of a number. 
DELIMITER //
CREATE FUNCTION square_number(n INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN n * n;
END //
DELIMITER ;
SELECT square_number(5);

# 7. Create a function to calculate the area of a circle. 
DELIMITER //
CREATE FUNCTION circle_area(radius INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN (22/7) * radius * radius;
END //
DELIMITER ;
SELECT circle_area(5);

# 8. Create a function to calculate the age from the date of birth. 
DELIMITER //
CREATE FUNCTION calculate_age(dob DATE)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, dob, CURDATE());
END //
DELIMITER ;
SELECT calculate_age('2003-05-15');

# 9. Create a function to calculate employee experience. 
DELIMITER //
CREATE FUNCTION employee_experience(joining_date DATE)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, joining_date, CURDATE());
END //
DELIMITER ;
SELECT employee_experience('2020-06-10');

# 10. Create a function to return PASS or FAIL based on marks. 
DELIMITER //
CREATE FUNCTION student_result(marks INT)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    IF marks >= 40 THEN
        RETURN 'PASS';
    ELSE
        RETURN 'FAIL';
    END IF;
END //
DELIMITER ;
SELECT student_result(75);