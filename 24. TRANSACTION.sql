--Transactions are vital for maintaining the accuracy and reliability of a database. They ensure that even if an operation fails or the system crashes, the data remains consistent and accurate.
--ACID Properties of Transaction
--The ACID properties describe the essential characteristics that ensure transactions are processed reliably:

--Atomicity: Guarantees that all parts of a transaction are completed successfully. If any part fails, the entire transaction is rolled back (the "all or nothing" principle).
--Consistency: Ensures that a transaction can only bring the database from one valid state to another, maintaining database invariants.
--Isolation: Provides the illusion that each transaction is the only one interacting with the database, thereby preventing transactions from interfering with each other.
--Durability: Once a transaction has been committed, it will remain so, even in the event of a system failure. This ensures that the effects of the transaction are permanently recorded in the database.

--Key Transaction Commands in PostgreSQL
--There are three main commands in a transaction block. They are:

--BEGIN: Starts a transaction block.
--COMMIT: Commits the current transaction block, making all changes made within the block permanent.
--ROLLBACK: Cancels all changes made in the current transaction block, reverting to the state before the transaction began.

--NOTE : If you commit then it can not be reversed
-- Use BEGIN … ROLLBACK when testing, so you don’t damage data accidentally.
-- Use BEGIN … COMMIT when you’re sure you want the changes.
BEGIN;
    DELETE FROM employees
        WHERE 
        emp_id = 2;     
    SELECT *
        FROM employees;      
ROLLBACK;
SELECT *
        FROM employees;  

--begin example
BEGIN;
    UPDATE students
    SET marks = 2
    WHERE 
    student_id = 1 ;

--rollback command allows users to undo changes made during a transaction and ensuring that any errors or unexpected issues do not compromise the databases accuracy.
COMMIT;