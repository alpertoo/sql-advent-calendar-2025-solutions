-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

with ranked_scores as (
    select
    subject,
    quiz_date,
    score,
    ROW_NUMBER() over (partition by subject order by quiz_date asc) as first_rank,
    ROW_NUMBER() OVER (partition by subject order by quiz_date desc) as last_rank
  from daily_quiz_scores
)
SELECT f.subject,
  f.quiz_date as first_date,
  f.score as first_score,
  l.quiz_date as last_date,
  l.score as last_score
FROM ranked_scores as f
join ranked_scores as l on f.subject = l.subject
WHERE f.first_rank = 1 and l.last_rank = 1
