-- Xom Data · Delivery performance by size class
-- Problem: https://xomdata.com/practice/medium-case-160
-- Solved: 2026-08-17

WITH delivery_rate AS (
    SELECT
        t.id,
        t.vehicle_type,
        t.capacity_tons,
        COUNT(s.id) AS shipment_count,

        COUNT(d.id) FILTER (
            WHERE d.results = 'success'
        ) AS delivered,

        CASE
            WHEN t.capacity_tons >= 10 THEN 'Large Truck'
            WHEN t.capacity_tons >= 5 THEN 'Medium Truck'
            ELSE 'Small Truck'
        END AS size_class

    FROM trucks t
    LEFT JOIN shipments s
        ON t.id = s.truck_id
    LEFT JOIN deliveries d
        ON d.shipment_id = s.id

    GROUP BY
        t.id,
        t.vehicle_type,
        t.capacity_tons
),

calculated AS (
    SELECT
        *,
        ROUND(
            delivered * 100.0 / NULLIF(shipment_count, 0),
            2
        ) AS delivery_rate
    FROM delivery_rate
)

SELECT
    vehicle_type,
    capacity_tons,
    shipment_count,
    size_class,
    delivered,
    delivery_rate,

    RANK() OVER (
        PARTITION BY size_class
        ORDER BY delivery_rate DESC
    ) AS rank_in_size

FROM calculated

ORDER BY
    size_class ASC,
    rank_in_size ASC,
    vehicle_type ASC;
