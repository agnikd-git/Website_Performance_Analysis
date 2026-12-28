SELECT * FROM website_sessions;


---- DATA VALIDATION----

-- Date range

SELECT MIN(session_date), MAX(session_date)
FROM website_sessions;


---- KPIs ----

-- TOTAL VISITORS

SELECT COUNT(DISTINCT visitor_id) AS total_users
FROM website_sessions;


-- TOTAL SESSIONS

SELECT COUNT(DISTINCT session_id) AS total_sessions
FROM website_sessions;


-- AVERAGE SESSION/ VISIT  DURATION

SELECT ROUND(AVG(visit_duration):: numeric,2) 
FROM website_sessions;


-- What is the average number of pages viewed per session?

SELECT
    ROUND(AVG(pages_viewed)::numeric, 2) AS avg_pages_per_session
FROM website_sessions;



-- What is the overall signup conversion rate?

SELECT 
	ROUND(
        (COUNT(*) FILTER (WHERE signup = 1)::numeric / COUNT(*)) * 100,
        2
    ) AS signup_rate
FROM website_sessions;


-- What is the overall download conversion rate?

SELECT 
	ROUND(
        (COUNT(*) FILTER (WHERE app_download = 1)::numeric / COUNT(*)) * 100,
        2
    ) AS download_rate
FROM website_sessions;





---- User Engagement ----

-- What is the average number of pages viewed per session?

SELECT
    ROUND(AVG(pages_viewed)::numeric, 2) AS avg_pages_per_session
FROM website_sessions;


-- Which days of the week have the highest average session duration?

SELECT
    day_name,
	ROUND(AVG(visit_duration) :: numeric, 2) AS average_session_duration
FROM website_sessions
GROUP BY day_name
ORDER BY average_session_duration DESC;


-- Which devices generate the highest user engagement


SELECT
    device,
    COUNT(*) AS total_sessions,
    COUNT(DISTINCT visitor_id) AS unique_visitors,
    ROUND(AVG(visit_duration)::numeric, 2) AS avg_duration_sec,
    ROUND(AVG(pages_viewed)::numeric, 2) AS avg_pages_viewed,
    ROUND((AVG(signup::numeric) * 100), 2) AS signup_rate_pct,
    ROUND((AVG(app_download::numeric) * 100), 2) AS app_download_rate_pct
FROM website_sessions
GROUP BY device
ORDER BY avg_duration_sec DESC;




------ User Acquisition & Conversion --------

-- How many visitors signed up?

SELECT count(signup) AS total
FROM website_sessions
WHERE signup = 1;



-- What is the overall signup conversion rate?

SELECT 
	ROUND(
        (COUNT(*) FILTER (WHERE signup = 1)::numeric / COUNT(*)) * 100,
        2
    ) AS signup_pct
FROM website_sessions;


-- Users who downloaded the app & user app conversion rate 

SELECT
    COUNT(*) FILTER (WHERE app_download = 1) AS app_download_visitors,
	ROUND(
        (COUNT(*) FILTER (WHERE app_download = 1)::numeric / COUNT(*)) * 100,
        2
    ) AS app_pct
FROM website_sessions;



------- USER DEMOGRAPHIC -------


-- TOTAL VISITORS

SELECT COUNT(DISTINCT visitor_id) AS total_users
FROM website_sessions;


-- TOTAL VISITOR (both signed up and guest) BY MONTH 

SELECT
    DATE_TRUNC('month', session_date::date)::date AS month,
    COUNT(DISTINCT visitor_id) AS total_unique_visitors,
    COUNT(DISTINCT visitor_id) FILTER (WHERE user_id IS NOT NULL) AS signed_up_visitors,
    COUNT(DISTINCT visitor_id) FILTER (WHERE user_id IS NULL) AS guest_visitors,
    COUNT(*) AS total_sessions
FROM website_sessions
GROUP BY DATE_TRUNC('month', session_date::date)::date
ORDER BY DATE_TRUNC('month', session_date::date)::date ASC;


-- TOTAL VISITORS, SIGNUP USERS AND DOWNLOAD USERS

SELECT
  	COUNT(DISTINCT visitor_id) AS total_visitors,
    COUNT(DISTINCT visitor_id) FILTER (WHERE user_id IS NOT NULL) AS signed_up_users,
    COUNT(DISTINCT visitor_id) FILTER (WHERE app_download = 1) AS guest_users
	
FROM website_sessions;


-- TOTAL VISITOR (both signed up and guest) BY country

SELECT 
		country,
		COUNT(DISTINCT visitor_id) AS total_users
FROM website_sessions
GROUP BY country
ORDER BY total_users DESC;


-- TOTAL VISITOR (both signed up and guest) BY age

SELECT
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 50 THEN '36-50'
        WHEN age >= 51 THEN '51+'
    END AS age_group,
    COUNT(DISTINCT visitor_id) AS total_visitors
FROM website_sessions
GROUP BY age_group
ORDER BY age_group ASC;


-- TOTAL VISITOR (both signed up and guest) BY device

SELECT 
		device,
		COUNT(DISTINCT visitor_id) AS total_users
FROM website_sessions
GROUP BY device
ORDER BY total_users DESC;








