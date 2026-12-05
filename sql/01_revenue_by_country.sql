
SELECT * FROM customer LIMIT 5;
SELECT * FROM invoice LIMIT 5;
SELECT * FROM InvoiceLine LIMIT 5;
SELECT COUNT(*) FROM invoice;

-- Which countries generate the most revenue?
SELECT
    BillingCountry,
    COUNT(*) AS num_invoices,
    ROUND(SUM(Total), 2) AS total_revenue
FROM Invoice
GROUP BY BillingCountry
ORDER BY total_revenue DESC;

-- How concentrated is revenue across countries?
SELECT
    BillingCountry,
    ROUND(SUM(Total), 2) AS total_revenue,
    ROUND(100.0 * SUM(Total) / (SELECT SUM(Total) FROM Invoice), 1) AS pct_of_total
FROM Invoice
GROUP BY BillingCountry
ORDER BY total_revenue DESC;


