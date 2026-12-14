-- 1. Categories where total sales are greater than 1000
SELECT category, SUM(sales) FROM data1 GROUP BY category HAVING SUM(sales) > 1000;

-- 2. Locations where total quantity sold is greater than 5
SELECT location, SUM(quantity) FROM data1 GROUP BY location HAVING SUM(quantity) > 5;

-- 3. Categories where average sales are greater than 300
SELECT category, AVG(sales) FROM data1 GROUP BY category HAVING AVG(sales) > 300;

-- 4. Locations having more than 3 orders
SELECT location, COUNT(orderid) FROM data1 GROUP BY location HAVING COUNT(orderid) > 3;

-- 5. Categories where maximum unit price is greater than 250
SELECT category, MAX(unitprice) FROM data1 GROUP BY category HAVING MAX(unitprice) > 250;

-- 6. Locations where total sales are less than 1500
SELECT location, SUM(sales) FROM data1 GROUP BY location HAVING SUM(sales) < 1500;

-- 7. Categories where minimum sales are greater than 200
SELECT category, MIN(sales) FROM data1 GROUP BY category HAVING MIN(sales) > 200;

-- 8. Locations where total sales > 1000 and orders > 3
SELECT location, SUM(sales), COUNT(orderid) FROM data1 GROUP BY location HAVING SUM(sales) > 1000 AND COUNT(orderid) > 3;

-- 9. Categories where average unit price > 150 and total quantity > 5
SELECT category, AVG(unitprice), SUM(quantity) FROM data1 GROUP BY category HAVING AVG(unitprice) > 150 AND SUM(quantity) > 5;

-- 10. Locations where total sales > 1000 and average sales > 250
SELECT location, SUM(sales), AVG(sales) FROM data1 GROUP BY location HAVING SUM(sales) > 1000 AND AVG(sales) > 250;

-- 11. Categories having more than 2 orders and total sales > 1000
SELECT category, COUNT(orderid), SUM(sales) FROM data1 GROUP BY category HAVING COUNT(orderid) > 2 AND SUM(sales) > 1000;

-- 12. Locations where maximum sales > 500 and minimum sales < 200
SELECT location, MAX(sales), MIN(sales) FROM data1 GROUP BY location HAVING MAX(sales) > 500 AND MIN(sales) < 200;

-- 13. Categories where total quantity > 5, average sales > 300 and orders > 3
SELECT category, SUM(quantity), AVG(sales), COUNT(orderid) FROM data1 GROUP BY category HAVING SUM(quantity) > 5 AND AVG(sales) > 300 AND COUNT(orderid) > 3;

-- 14. Find maximum sales in each category
SELECT category, MAX(sales) FROM data1 GROUP BY category;

-- 15. Find minimum unit price in each location
SELECT location, MIN(unitprice) FROM data1 GROUP BY location;
