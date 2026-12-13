/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/


SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg),0) AS MEDIAN_SALARY,
    COUNT(jpf.*) AS DEMAND_COUNT,
    ROUND(ln(COUNT(jpf.*)),2) AS LN_DEMAND_COUNT,
    ROUND((MEDIAN(jpf.salary_year_avg)*ln(COUNT(jpf.*)))/1000000, 2) AS OPTIMAL_SCORE
    
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim as sjd
    ON jpf.job_id = sjd.job_id
    INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id

WHERE jpf.job_title_short = 'Data Engineer'
AND jpf.job_work_from_home = 'True'
AND jpf.salary_year_avg IS NOT NULL

GROUP BY sd.skills
HAVING COUNT(jpf.*) > 100 

ORDER BY  OPTIMAL_SCORE DESC
LIMIT 25;-- Filter for skills with at least 100 job postings to ensure statistical significance





















