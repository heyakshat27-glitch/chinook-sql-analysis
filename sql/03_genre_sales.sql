-- Which music genres generate the most revenue?
SELECT
    g.Name AS genre,
    SUM(il.Quantity) AS tracks_sold,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS revenue,
    ROUND(100.0 * SUM(il.UnitPrice * il.Quantity)
          / (SELECT SUM(UnitPrice * Quantity) FROM InvoiceLine), 1) AS pct_of_total
FROM InvoiceLine il
JOIN Track t ON il.TrackId = t.TrackId
JOIN Genre g ON t.GenreId = g.GenreId
GROUP BY g.Name
ORDER BY revenue DESC;