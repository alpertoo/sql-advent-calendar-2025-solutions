-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH daily_counts AS (
  SELECT 
    DATE(m.sent_at) AS sent_day,
    m.sender_id AS user_id,
    COUNT(*) AS message_count
  FROM npn_messages AS m
  GROUP BY DATE(m.sent_at), m.sender_id
),
ranked AS (
  SELECT
    dc.sent_day,
    dc.user_id,
    dc.message_count,
    DENSE_RANK() OVER (
      partition by dc.sent_day
      order by dc.message_count DESC
    ) AS dr
  FROM daily_counts AS dc
)
SELECT r.sent_day, u.user_id, u.user_name, r.message_count
FROM ranked AS r
JOIN npn_users AS u
ON u.user_id = r.user_id
WHERE r.dr = 1
ORDER BY r.sent_day, u.user_id;
