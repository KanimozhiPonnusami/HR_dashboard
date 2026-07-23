create table sales1(
Order_ID VARCHAR2(10),   
Order_Date DATE,
Customer_ID VARCHAR2(10),
Customer_Name VARCHAR2(50),   
Product VARCHAR2(50),       
Product_Category VARCHAR2(30),        
Quantity NUMBER(10),          
Unit_Price NUMBER(10,2),       
Total_Cost NUMBER(10,2),    
Region  VARCHAR2(20),     
Sales_Amount NUMBER(10,2),      
Profit  NUMBER(10,2),    
Sales_Category VARCHAR2(20) 
);
---Total sales
SELECT SUM(Sales_Amount) AS Total_Sales
FROM Sales1;
---profit
SELECT SUM(Profit) AS Total_Profit
FROM Sales1;
---sales by month
SELECT
    TO_CHAR(Order_Date,'Mon YYYY') AS Month,
    SUM(Sales_Amount) AS Monthly_Sales
FROM Sales1
GROUP BY
    TO_CHAR(Order_Date,'Mon YYYY'),
    EXTRACT(YEAR FROM Order_Date),
    EXTRACT(MONTH FROM Order_Date)
ORDER BY
    EXTRACT(YEAR FROM Order_Date),
    EXTRACT(MONTH FROM Order_Date);
---year to year   
SELECT
    EXTRACT(YEAR FROM Order_Date) AS Year,
    SUM(Sales_Amount) AS YTD_Sales
FROM Sales1
GROUP BY EXTRACT(YEAR FROM Order_Date)
ORDER BY Year;

---product wise revenue
SELECT
    Product,
    SUM(Sales_Amount) AS Revenue
FROM Sales1
GROUP BY Product
ORDER BY Revenue DESC;

---region wise profit
SELECT
    Region,
    SUM(Profit) AS Total_Profit
FROM Sales1
GROUP BY Region
ORDER BY Total_Profit DESC;

--- top 10customers
SELECT *
FROM
(
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Sales_Amount) AS Total_Sales
    FROM Sales1
    GROUP BY Customer_ID, Customer_Name
    ORDER BY Total_Sales DESC
)
WHERE ROWNUM <= 10;

---Best selling product
SELECT
    Product,
    SUM(Quantity) AS Total_Quantity
FROM Sales1
GROUP BY Product
ORDER BY Total_Quantity DESC;

---product sales

SELECT
    Product,
    SUM(Sales_Amount) AS Total_Sales,
    RANK() OVER(ORDER BY SUM(Sales_Amount) DESC) AS Sales_Rank
FROM Sales1
GROUP BY Product;

--Month over Month
SELECT
    Month,
    Monthly_Sales,
    Previous_Month_Sales,
    ROUND(
        ((Monthly_Sales - Previous_Month_Sales)
        / Previous_Month_Sales) * 100,
        2
    ) AS Growth_Percentage
FROM
(
    SELECT
        TO_CHAR(TRUNC(Order_Date,'MM'),'Mon YYYY') AS Month,
        SUM(Sales_Amount) AS Monthly_Sales,
        LAG(SUM(Sales_Amount))
            OVER(ORDER BY TRUNC(Order_Date,'MM')) AS Previous_Month_Sales
    FROM Sales1
    GROUP BY TRUNC(Order_Date,'MM')
)
ORDER BY TO_DATE(Month,'Mon YYYY');