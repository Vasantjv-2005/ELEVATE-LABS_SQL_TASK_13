TASK 13 – SQL TRANSACTIONS

Objective:
To understand how SQL transactions work using START TRANSACTION, COMMIT, and ROLLBACK, and to learn ACID concepts.

Database Used:
intern_training_db

Table Used:
employees_constraints

--------------------------------------------------

Steps Performed:

1. Created employees_constraints table with:
   - PRIMARY KEY
   - UNIQUE email
   - CHECK on age (18–60)
   - CHECK on salary (>=30000)
   - DEFAULT join_date
   - DEFAULT status

2. Inserted sample employee records.

3. Started a transaction using:

   START TRANSACTION;

4. Updated employee salary.

5. Verified temporary changes using SELECT.

6. Used ROLLBACK to cancel changes and confirmed data returned to original state.

7. Started another transaction.

8. Updated salary again.

9. Used COMMIT to permanently save changes.

10. Verified final data.

11. Checked current isolation level.

12. Set READ COMMITTED isolation to prevent dirty reads.

--------------------------------------------------

ACID Concepts Learned:

Atomicity:
All operations inside a transaction succeed together or fail together.

Consistency:
Database remains valid before and after transactions.

Isolation:
Multiple transactions do not interfere with each other.

Durability:
Once committed, data remains saved even after system failure.

--------------------------------------------------

Failure Simulation:

Salary update was rolled back using ROLLBACK to simulate failure.

--------------------------------------------------

Real World Mapping:

Similar to banking systems:
Money is debited and credited inside one transaction.
If any step fails, everything is rolled back.

--------------------------------------------------

Conclusion:

Transactions ensure safe and reliable data operations.
ROLLBACK protects against mistakes.
COMMIT permanently stores changes.
Isolation levels help avoid dirty reads and data conflicts.

Task-13 completed successfully.
