USE PintTracker;

-- Q1: Which pubs serve Guinness and what is the validated price at each one?
SELECT p.Pub_Name, p.Neighbourhood, b.Beverage_Name, b.Beverage_Size, pr.Price, pr.Reported_At
FROM Price_Reports pr
JOIN Pubs p ON pr.Pub_ID = p.Pub_ID
JOIN Beverages b ON pr.Beverage_ID = b.Beverage_ID
WHERE b.Beverage_Name = 'Guinness'
  AND pr.Is_Validated = TRUE
ORDER BY pr.Price ASC;

-- Q2: Average, minimum and maximum price per beverage category
SELECT c.Category_Name,
       COUNT(pr.Report_ID) AS Total_Reports,
       ROUND(AVG(pr.Price), 2) AS Avg_Price,
       MIN(pr.Price) AS Min_Price,
       MAX(pr.Price) AS Max_Price
FROM Price_Reports pr
JOIN Beverages b ON pr.Beverage_ID = b.Beverage_ID
JOIN Categories c ON b.Category_ID = c.Category_ID
WHERE pr.Is_Validated = TRUE
GROUP BY c.Category_ID, c.Category_Name
ORDER BY Avg_Price DESC;

-- Q3: Average price of a Guinness pint per pub, cheapest first
SELECT p.Pub_Name, p.Neighbourhood,
       ROUND(AVG(pr.Price), 2) AS Avg_Guinness_Price,
       COUNT(pr.Report_ID) AS Reports_Count
FROM Price_Reports pr
JOIN Pubs p ON pr.Pub_ID = p.Pub_ID
JOIN Beverages b ON pr.Beverage_ID = b.Beverage_ID
WHERE b.Beverage_Name = 'Guinness'
  AND pr.Is_Validated = TRUE
GROUP BY p.Pub_ID, p.Pub_Name, p.Neighbourhood
ORDER BY Avg_Guinness_Price ASC;

-- Q4: Users with 3 or more validated price reports
SELECT u.Username, u.Reputation_Score,
       COUNT(pr.Report_ID) AS Total_Validated_Reports
FROM Price_Reports pr
JOIN Users u ON pr.User_ID = u.User_ID
WHERE pr.Is_Validated = TRUE
GROUP BY u.User_ID, u.Username, u.Reputation_Score
HAVING COUNT(pr.Report_ID) >= 3
ORDER BY Total_Validated_Reports DESC, u.Reputation_Score DESC;

-- Q5: Users who qualify for a VIP campaign (4+ validated reports and reputation above 4.0)
SELECT u.Username, u.Email, u.Reputation_Score,
       COUNT(pr.Report_ID) AS Total_Validated_Reports,
       MAX(pr.Reported_At) AS Last_Active
FROM Users u
JOIN Price_Reports pr ON u.User_ID = pr.User_ID
WHERE pr.Is_Validated = TRUE
GROUP BY u.User_ID, u.Username, u.Email, u.Reputation_Score
HAVING COUNT(pr.Report_ID) >= 4
   AND u.Reputation_Score > 4.0
ORDER BY Total_Validated_Reports DESC, u.Reputation_Score DESC;
