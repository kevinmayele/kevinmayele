# Counting activity without losing empty groups

**INF1096 · MySQL · Fall 2026**

In a veterinary-clinic data model, a veterinarian can exist before any appointments are booked. That raised a reporting question: how do I show everyone, including people with zero appointments?

Here is a small example I wrote for this portfolio. Two support queues stand in for the parent records, and tickets stand in for related activity.

```sql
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
```

| Queue | Ticket count |
| --- | ---: |
| Desktop | 2 |
| Network | 0 |

The left join keeps the Network queue in the result. Its joined ticket ID is null, so counting that column gives zero. Using `COUNT(*)` here would count the retained queue row and return one. This is the edge case I now check first when I write an activity report.

[Run the standalone query](queue-activity.sql). I also checked this portable example with SQLite and obtained the two rows shown above.
