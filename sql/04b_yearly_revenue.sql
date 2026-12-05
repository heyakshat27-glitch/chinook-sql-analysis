SELECT
    strftime('%Y', InvoiceDate) AS year,
    COUNT(*) AS num_invoices,
    ROUND(SUM(Total), 2) AS revenue
FROM Invoice
GROUP BY year
ORDER BY year;