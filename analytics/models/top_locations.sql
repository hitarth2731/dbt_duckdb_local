SELECT
    job_location,
    COUNT(*) AS postings
FROM {{ ref('jobs_postings') }}
GROUP BY job_location
ORDER BY postings DESC
LIMIT 10