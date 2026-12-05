-- Which sales rep generates the most revenue?
SELECT
    e.EmployeeId,
    e.FirstName || ' ' || e.LastName AS sales_rep,
    COUNT(DISTINCT c.CustomerId) AS num_customers,
    ROUND(SUM(i.Total), 2) AS total_revenue,
    ROUND(SUM(i.Total) / COUNT(DISTINCT c.CustomerId), 2) AS revenue_per_customer
FROM Employee e
JOIN Customer c ON c.SupportRepId = e.EmployeeId
JOIN Invoice i ON i.CustomerId = c.CustomerId
GROUP BY e.EmployeeId, e.FirstName, e.LastName
ORDER BY total_revenue DESC;