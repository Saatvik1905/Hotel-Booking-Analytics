-- Q1 - Retrieve and sort
SELECT booking_id, hotel, adr, lead_time
        FROM bookings
        ORDER BY adr DESC
        LIMIT 10;

-- Q2 - Filter with AND and BETWEEN
SELECT booking_id, hotel, lead_time, adr
        FROM bookings
        WHERE hotel = 'City Hotel'
          AND lead_time BETWEEN 0 AND 30
        ORDER BY adr DESC
        LIMIT 10;

-- Q3 - IN, OR and LIKE filters
SELECT b.booking_id, b.hotel, c.market_segment, b.adr
        FROM bookings AS b
        INNER JOIN booking_channels AS c
            ON b.booking_id = c.booking_id
        WHERE b.hotel IN ('City Hotel', 'Resort Hotel')
          AND (c.market_segment LIKE '%Online%' OR c.market_segment = 'Direct')
        ORDER BY b.adr DESC
        LIMIT 10;

-- Q4 - NULL values and COALESCE
SELECT
            COUNT(*) AS total_bookings,
            SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END) AS missing_country,
            SUM(CASE WHEN company IS NULL THEN 1 ELSE 0 END) AS missing_company,
            SUM(CASE WHEN agent IS NULL THEN 1 ELSE 0 END) AS missing_agent,
            SUM(CASE WHEN COALESCE(agent, 0) = 0 THEN 1 ELSE 0 END) AS no_agent_or_missing
        FROM booking_channels;

-- Q5 - Aggregate functions
SELECT
            COUNT(*) AS booking_count,
            ROUND(SUM(adr), 2) AS total_adr,
            ROUND(AVG(adr), 2) AS average_adr,
            ROUND(MIN(adr), 2) AS minimum_adr,
            ROUND(MAX(adr), 2) AS maximum_adr
        FROM bookings;

-- Q6 - GROUP BY, HAVING, ROUND and CASE
SELECT
            CASE
                WHEN adr < 75 THEN 'Below 75'
                WHEN adr < 150 THEN '75 to 149.99'
                ELSE '150 and above'
            END AS adr_band,
            COUNT(*) AS booking_count,
            ROUND(AVG(adr), 2) AS average_adr
        FROM bookings
        GROUP BY adr_band
        HAVING COUNT(*) > 100
        ORDER BY average_adr;

-- Q7 - INNER JOIN and business question
SELECT
            b.hotel,
            c.market_segment,
            COUNT(*) AS booking_count,
            ROUND(AVG(b.adr), 2) AS average_adr
        FROM bookings AS b
        INNER JOIN booking_channels AS c
            ON b.booking_id = c.booking_id
        GROUP BY b.hotel, c.market_segment
        HAVING COUNT(*) >= 100
        ORDER BY average_adr DESC;

-- Q8 - LEFT JOIN
SELECT
            COALESCE(c.market_segment, 'Unknown') AS market_segment,
            COUNT(b.booking_id) AS booking_count,
            ROUND(AVG(b.adr), 2) AS average_adr
        FROM bookings AS b
        LEFT JOIN booking_channels AS c
            ON b.booking_id = c.booking_id
        GROUP BY COALESCE(c.market_segment, 'Unknown')
        ORDER BY booking_count DESC;

-- Q9 - Business question: lead-time group and hotel
SELECT
            b.hotel,
            CASE
                WHEN b.lead_time <= 7 THEN '0-7 days'
                WHEN b.lead_time <= 30 THEN '8-30 days'
                WHEN b.lead_time <= 90 THEN '31-90 days'
                ELSE 'More than 90 days'
            END AS lead_time_group,
            COUNT(*) AS booking_count,
            ROUND(AVG(b.adr), 2) AS average_adr,
            ROUND(AVG(b.is_canceled) * 100, 2) AS cancellation_rate_pct
        FROM bookings AS b
        GROUP BY b.hotel, lead_time_group
        ORDER BY b.hotel, average_adr DESC;

-- Q10 - Business question: customer and deposit type
SELECT
            c.customer_type,
            c.deposit_type,
            COUNT(*) AS booking_count,
            ROUND(AVG(b.adr), 2) AS average_adr,
            ROUND(AVG(b.is_canceled) * 100, 2) AS cancellation_rate_pct
        FROM bookings AS b
        INNER JOIN booking_channels AS c
            ON b.booking_id = c.booking_id
        GROUP BY c.customer_type, c.deposit_type
        HAVING COUNT(*) >= 50
        ORDER BY average_adr DESC;

