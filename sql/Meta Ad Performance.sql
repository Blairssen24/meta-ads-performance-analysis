CREATE DATABASE MetaAdDB;

USE MetaAdDB;

EXEC sp_columns ad_events;

-- RELATIONSHIPS 
-- ads and campaigns
ALTER TABLE ads
ADD CONSTRAINT FK_Ads_Campaigns
FOREIGN KEY (campaign_id)
REFERENCES campaigns(campaign_id);

-- ad_events and ads
ALTER TABLE ad_events
ADD CONSTRAINT FK_AdEvents_Ads
FOREIGN KEY (ad_id)
REFERENCES ads(ad_id);

-- ad_events and users

--DELETE FROM ad_events
--WHERE user_id IN (
--    SELECT DISTINCT a.user_id
--    FROM ad_events a
--    LEFT JOIN users u ON a.user_id = u.user_id
--    WHERE u.user_id IS NULL
--);

ALTER TABLE ad_events
ADD CONSTRAINT FK_AdEvents_Users
FOREIGN KEY (user_id)
REFERENCES users(user_id);

-- Verify Table Relationships (Joins)
SELECT 
    ae.event_id,
    ae.event_type,
    ae.timestamp,
    a.ad_platform,
    a.ad_type,
    c.name AS campaign_name,
    u.user_gender,
    u.country,
    u.age_group
FROM ad_events ae
JOIN ads a ON ae.ad_id = a.ad_id
JOIN campaigns c ON a.campaign_id = c.campaign_id
JOIN users u ON ae.user_id = u.user_id;

-- Data Coverage (Row Counts)
--SELECT 
--    (SELECT COUNT(*) FROM campaigns) AS campaign_count,
--    (SELECT COUNT(*) FROM ads) AS ad_count,
--    (SELECT COUNT(*) FROM ad_events) AS ad_event_count,
--    (SELECT COUNT(*) FROM users) AS user_count;


---                 KPI's
--Total Impressions, Clicks, Shares, Purchases
--SELECT 
--    event_type,
--    COUNT(*) AS total_events
--FROM ad_events
--GROUP BY event_type
--ORDER BY total_events DESC;

-- Impressions, Clicks, Shares… Per Ad
SELECT 
    a.ad_id,
    a.ad_platform,
    a.ad_type,
    ae.event_type,
    COUNT(*) AS total_events
FROM ad_events ae
JOIN ads a 
    ON ae.ad_id = a.ad_id
GROUP BY 
    a.ad_id,
    a.ad_platform,
    a.ad_type,
    ae.event_type
ORDER BY 
    a.ad_id, total_events DESC;

-- Audience Breakdown
SELECT 
    u.country,
    u.user_gender,
    ae.event_type,
    COUNT(*) AS total_events
FROM ad_events ae
JOIN users u
    ON ae.user_id = u.user_id
GROUP BY 
    u.country,
    u.user_gender,
    ae.event_type
ORDER BY 
    total_events DESC;

-- Impressions, Clicks, Purchases Per Campaign
SELECT 
    c.campaign_id,
    c.name AS campaign_name,
    ae.event_type,
    COUNT(*) AS total_events
FROM ad_events ae
JOIN ads a 
    ON ae.ad_id = a.ad_id
JOIN campaigns c
    ON a.campaign_id = c.campaign_id
GROUP BY 
    c.campaign_id, 
    c.name,
    ae.event_type
ORDER BY 
    c.campaign_id, total_events DESC;

-- Impressions
SELECT 
    COUNT(*) AS Total_Impressions
FROM ad_events
WHERE event_type = 'Impression';

-- Impressions Per Ad (to see which ad performs best)
SELECT 
    a.ad_id,
    a.ad_platform,
    a.ad_type,
    COUNT(ae.event_id) AS Impressions
FROM ad_events ae
JOIN ads a 
    ON ae.ad_id = a.ad_id
WHERE ae.event_type = 'Impression'
GROUP BY 
    a.ad_id, 
    a.ad_platform, 
    a.ad_type
ORDER BY 
    Impressions DESC;

-- Impression per campaigns
SELECT 
    c.campaign_id,
    c.name AS Campaign_Name,
    COUNT(ae.event_id) AS Impressions
FROM ad_events ae
JOIN ads a 
    ON ae.ad_id = a.ad_id
JOIN campaigns c 
    ON a.campaign_id = c.campaign_id
WHERE ae.event_type = 'Impression'
GROUP BY 
    c.campaign_id, 
    c.name
ORDER BY 
    Impressions DESC;

-- Impressions by Demography
SELECT 
    u.country,
    u.user_gender,
    COUNT(ae.event_id) AS Impressions
FROM ad_events ae
JOIN users u 
    ON ae.user_id = u.user_id
WHERE ae.event_type = 'Impression'
GROUP BY 
    u.country, 
    u.user_gender
ORDER BY 
    Impressions DESC;

--- CLICKS
SELECT COUNT(*) AS Total_Clicks
FROM ad_events
WHERE event_type = 'Click';

--- SHARE
SELECT COUNT(*) AS Total_Shares
FROM ad_events
WHERE event_type = 'Share';

--- COMMENTS
SELECT COUNT(*) AS Total_Comments
FROM ad_events
WHERE event_type = 'Comment';

-- PURCHASES
SELECT COUNT(*) AS Total_Purchases
FROM ad_events
WHERE event_type = 'Purchase';

--- ENGAGEMENTS
SELECT 
    COUNT(*) AS Total_Engagements
FROM ad_events
WHERE LOWER(TRIM(event_type)) IN ('click', 'share', 'comment');

-- Count of impressions, shares, comments, purchases
--SELECT event_type, COUNT(*) AS cnt
--FROM ad_events
--GROUP BY event_type
--ORDER BY cnt DESC;

--- CTR(Click Through Rate %), (how many people clicked your ad after seeing it.)
SELECT 
    ROUND(
        (CAST(SUM(CASE WHEN LOWER(event_type) = 'click' THEN 1 ELSE 0 END) AS FLOAT) /
         NULLIF(SUM(CASE WHEN LOWER(event_type) IN ('click', 'share', 'comment') THEN 1 ELSE 0 END), 0)) * 100, 0
    ) AS CTR_Percentage
FROM ad_events;

-- ENGAGEMENT RATE (tells you how many people interacted with your ad (by clicking, sharing, or commenting) compared to how many people saw it (impressions))
SELECT 
    ROUND(
        (CAST(SUM(CASE WHEN LOWER(event_type) IN ('click','share','comment') THEN 1 ELSE 0 END) AS FLOAT) /
         NULLIF(SUM(CASE WHEN LOWER(event_type) = 'impression' THEN 1 ELSE 0 END), 0)) * 100, 0
    ) AS Engagement_Rate
FROM ad_events;

-- CONVERSION RATE
SELECT 
    ROUND(
        (CAST(SUM(CASE WHEN event_type = 'Purchase' THEN 1 ELSE 0 END) AS FLOAT) /
         NULLIF(SUM(CASE WHEN event_type = 'Click' THEN 1 ELSE 0 END), 0)) * 100, 0
    ) AS Conversion_Rate
FROM ad_events;

-- PURCHASE RATE
SELECT 
    ROUND(
        (CAST(SUM(CASE WHEN event_type = 'Purchase' THEN 1 ELSE 0 END) AS FLOAT) /
         NULLIF(SUM(CASE WHEN event_type = 'Impression' THEN 1 ELSE 0 END), 0)) * 100, 0
    ) AS Purchase_Rate
FROM ad_events;

-- TOTAL BUDGET
SELECT 
    SUM(total_budget) AS Total_Budget
FROM campaigns;

SELECT 
    CAST(ROUND(SUM(total_budget) / 1000000.0, 0) AS INT) * 1000000 AS Total_Budget
FROM campaigns;

-- AVG BUDGET PER CAMPAIGN
SELECT 
    ROUND(AVG(total_budget), 0) AS Avg_Budget_Per_Campaign
FROM campaigns;

-- AVG SPEND PER AD
SELECT 
    ROUND(SUM(c.total_budget) / COUNT(a.ad_id), 0) AS Avg_Spend_Per_Ad
FROM campaigns c
JOIN ads a ON c.campaign_id = a.campaign_id;

-- AVG ENGAGEMENTS PER AD
SELECT 
    ROUND(
        CAST(SUM(CASE WHEN event_type IN ('Click', 'Share', 'Comment') THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(DISTINCT ad_id), 
    0) AS Avg_Engagement_Per_Ad
FROM ad_events;


--                  INSIGHT
-- Target Gender
SELECT 
    a.target_gender,

    SUM(CASE WHEN e.event_type = 'Impression' THEN 1 ELSE 0 END) AS Impressions,
    SUM(CASE WHEN e.event_type = 'Click' THEN 1 ELSE 0 END) AS Clicks,
    SUM(CASE WHEN e.event_type = 'Comment' THEN 1 ELSE 0 END) AS Comments,
    SUM(CASE WHEN e.event_type = 'Share' THEN 1 ELSE 0 END) AS Shares,
    SUM(CASE WHEN e.event_type = 'Purchase' THEN 1 ELSE 0 END) AS Purchases,

    -- Engagements = Click + Comment + Share
    SUM(CASE WHEN e.event_type IN ('Click', 'Comment', 'Share') THEN 1 ELSE 0 END) AS Engagements

FROM ad_events e
JOIN ads a 
    ON e.ad_id = a.ad_id
GROUP BY a.target_gender
ORDER BY Impressions DESC;

-- Target Age
SELECT 
    a.target_age_group,

    SUM(CASE WHEN e.event_type = 'Impression' THEN 1 ELSE 0 END) AS Impressions,
    SUM(CASE WHEN e.event_type = 'Click' THEN 1 ELSE 0 END) AS Clicks,
    SUM(CASE WHEN e.event_type = 'Comment' THEN 1 ELSE 0 END) AS Comments,
    SUM(CASE WHEN e.event_type = 'Share' THEN 1 ELSE 0 END) AS Shares,
    SUM(CASE WHEN e.event_type = 'Purchase' THEN 1 ELSE 0 END) AS Purchases,

    -- Engagements = Click + Comment + Share
    SUM(CASE WHEN e.event_type IN ('Click', 'Comment', 'Share') THEN 1 ELSE 0 END) AS Engagements

FROM ad_events e
JOIN ads a 
    ON e.ad_id = a.ad_id
GROUP BY a.target_age_group
ORDER BY Impressions DESC;

-- Country – Map
SELECT 
    u.country,

    SUM(CASE WHEN e.event_type = 'Impression' THEN 1 ELSE 0 END) AS Impressions,
    SUM(CASE WHEN e.event_type = 'Click' THEN 1 ELSE 0 END) AS Clicks,
    SUM(CASE WHEN e.event_type = 'Comment' THEN 1 ELSE 0 END) AS Comments,
    SUM(CASE WHEN e.event_type = 'Share' THEN 1 ELSE 0 END) AS Shares,
    SUM(CASE WHEN e.event_type = 'Purchase' THEN 1 ELSE 0 END) AS Purchases,

    -- Engagements = Click + Comment + Share
    SUM(CASE WHEN e.event_type IN ('Click', 'Comment', 'Share') THEN 1 ELSE 0 END) AS Engagements

FROM ad_events e
JOIN users u 
    ON e.user_id = u.user_id
GROUP BY u.country
ORDER BY Impressions DESC;

-- Calendar Month
SELECT TOP 5 *
FROM ad_events;

SELECT
    DATENAME(MONTH, e.[timestamp]) AS Month_Name,
    MONTH(e.[timestamp]) AS Month_Number,
    
    SUM(CASE WHEN e.event_type = 'Impression' THEN 1 ELSE 0 END) AS Impressions,
    SUM(CASE WHEN e.event_type = 'Click' THEN 1 ELSE 0 END) AS Clicks,
    SUM(CASE WHEN e.event_type = 'Purchase' THEN 1 ELSE 0 END) AS Purchases,
    SUM(CASE WHEN e.event_type IN ('Click', 'Share', 'Comment') THEN 1 ELSE 0 END) AS Engagements

FROM ad_events e
GROUP BY DATENAME(MONTH, e.[timestamp]), MONTH(e.[timestamp])
ORDER BY Month_Number;

-- Weekly Trend
SELECT
    DATEPART(WEEK, e.[timestamp]) AS Week_Number,
    a.ad_type,
    
    SUM(CASE WHEN e.event_type = 'Impression' THEN 1 ELSE 0 END) AS Impressions,
    SUM(CASE WHEN e.event_type = 'Click' THEN 1 ELSE 0 END) AS Clicks,
    SUM(CASE WHEN e.event_type = 'Purchase' THEN 1 ELSE 0 END) AS Purchases,
    SUM(CASE WHEN e.event_type IN ('Click','Share','Comment') THEN 1 ELSE 0 END) AS Engagements

FROM ad_events e
JOIN ads a ON e.ad_id = a.ad_id
GROUP BY DATEPART(WEEK, e.[timestamp]), a.ad_type
ORDER BY Week_Number;

-- Hourly Trend
SELECT 
    time_of_day,
    COUNT(*) AS Total_Events
FROM ad_events
GROUP BY time_of_day
ORDER BY 
    CASE 
        WHEN time_of_day = 'Morning' THEN 1
        WHEN time_of_day = 'Afternoon' THEN 2
        WHEN time_of_day = 'Evening' THEN 3
        WHEN time_of_day = 'Night' THEN 4
        ELSE 5
    END;


-- Analysis by Ad Type
SELECT 
    ad_type,
    ad_platform,
    COUNT(*) AS Total_Events,
    SUM(CASE WHEN event_type = 'Impression' THEN 1 ELSE 0 END) AS Impressions,
    SUM(CASE WHEN event_type = 'Click' THEN 1 ELSE 0 END) AS Clicks,
    SUM(CASE WHEN event_type IN ('Click','Share','Comment') THEN 1 ELSE 0 END) AS Engagements,
    SUM(CASE WHEN event_type = 'Purchase' THEN 1 ELSE 0 END) AS Purchases
FROM ad_events e
JOIN ads a ON e.ad_id = a.ad_id
GROUP BY ad_type, ad_platform
ORDER BY ad_type, ad_platform;











