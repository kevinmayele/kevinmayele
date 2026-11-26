WITH queues AS (
    SELECT 1 AS id, 'Desktop' AS name
    UNION ALL SELECT 2, 'Network'
),
tickets AS (
    SELECT 101 AS id, 1 AS queue_id
    UNION ALL SELECT 102, 1
)
SELECT q.name, COUNT(t.id) AS ticket_count
FROM queues AS q
LEFT JOIN tickets AS t ON t.queue_id = q.id
GROUP BY q.id, q.name
ORDER BY q.id;
