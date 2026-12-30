-- Module 2 homework (2026 questions), run in BigQuery
-- Each row has a `filename` column saying which CSV it came from,
-- so LIKE picks out the months we want.

-- Q3: yellow taxi rows, all of 2020
SELECT COUNT(*)
FROM `project-c25ce484-e235-4acc-a53.demo_dataset.yellow_tripdata`
WHERE filename LIKE '%2020%';

-- Q4: green taxi rows, all of 2020
SELECT COUNT(*)
FROM `project-c25ce484-e235-4acc-a53.demo_dataset.green_tripdata`
WHERE filename LIKE '%2020%';

-- Q5: yellow taxi rows, March 2021
SELECT COUNT(*)
FROM `project-c25ce484-e235-4acc-a53.demo_dataset.yellow_tripdata`
WHERE filename LIKE '%2021-03%';