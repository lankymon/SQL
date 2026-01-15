-- ============================================
-- SQL Cleaning Script for Training Data
-- ============================================

-- 1. Create table for labelled sentences
CREATE TABLE IF NOT EXISTS sentences (
    id INTEGER PRIMARY KEY,
    text TEXT NOT NULL,
    label TEXT NOT NULL
);

-- 2. Insert sample training rows
INSERT INTO sentences (text, label) VALUES
('What time is the meeting?', 'question'),
('Please send the report.', 'command'),
('The weather is nice today.', 'statement'),
('I think this approach is better.', 'opinion');

-- 3. Basic text cleaning
-- Lowercase + trim whitespace
UPDATE sentences
SET text = LOWER(TRIM(text));

-- 4. Extract cleaned training samples
SELECT id, text, label
FROM sentences
WHERE text IS NOT NULL
  AND label IN ('question', 'command', 'statement', 'opinion');

-- 5. Optional: filter by label
-- SELECT * FROM sentences WHERE label = 'question';