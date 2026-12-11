create database banking_db;
use banking_db;
TRUNCATE TABLE transactions;
CREATE TABLE transactions_details (
    Transaction_ID INT AUTO_INCREMENT PRIMARY KEY,
    Customer_ID varchar(20),
    Transaction_Date DATETIME,
    Transaction_Type VARCHAR(20),
    Amount DECIMAL(10,2),
    Branch_ID INT,
    Channel VARCHAR(30),
    Fraud_Flag INT
);
Alter table transactions_details add column Transaction_status varchar(30);
Alter table transactions_details add column Branch_name varchar(30);

select * from transactions_details;
desc transactions_details;

select * from transactions_details order by Transaction_ID desc;

select count(*) as total_transaction from transactions_details;

select channel,count(*) as total_channel_transaction from transactions_details group by Channel;

select sum(Amount) as total_transaction_amount from transactions_details;

select avg(Amount) as average_amount from transactions_details;

SELECT * FROM transactions_details WHERE Amount > 30000 order by Transaction_ID;



SELECT
Branch_ID,
COUNT(*) AS Total_Transactions,
SUM(Amount) AS Revenue
FROM transactions_details
GROUP BY Branch_ID
ORDER BY Revenue DESC;

SELECT
Customer_ID,
SUM(Amount) AS Total_Spent
FROM transactions_details
GROUP BY Customer_ID
ORDER BY Total_Spent DESC
LIMIT 10;

SELECT
COUNT(*) AS Fraud_Count
FROM transactions_details
WHERE Fraud_Flag = 1;

UPDATE transactions_details
SET Transaction_status =
CASE FLOOR(1 + RAND()*3)
    WHEN 1 THEN 'Success'
    WHEN 2 THEN 'Failed'
    WHEN 3 THEN 'Pending'
END
WHERE Transaction_status IS NULL;

UPDATE transactions_details
SET Branch_name =
CASE FLOOR(1 + RAND()*5)
    WHEN 1 THEN 'Anna nagar'
    WHEN 2 THEN 'Padi'
    WHEN 3 THEN 'Ashok nagar'
    WHEN 4 THEN 'Mogappair'
    WHEN 5 THEN 'Ambattur'
END
WHERE Branch_name IS NULL;