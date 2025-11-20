# 📊 Meta Ads Performance Analysis  
**Data Storytelling | SQL + Power BI | Campaign Optimization & Engagement Insights**

---

## 📘 Table of Contents  

1. [Project Overview](#1-project-overview)  
2. [Business Problem Statement](#2-business-problem-statement)  
3. [Analytical Objectives](#3-analytical-objectives)  
4. [Tools & Technologies](#4-tools--technologies)  
5. [Dataset Overview](#5-dataset-overview)  
6. [Data Preparation & Cleaning (SQL)](#6-data-preparation--cleaning-sql)  
7. [KPIs & Case Study Questions](#7-kpis--case-study-questions)  
   - [Campaign Performance KPIs](#campaign-performance-kpis)  
   - [Audience & Interest Insights](#audience--interest-insights)  
   - [Ad Creative & Platform Breakdown](#ad-creative--platform-breakdown)  
8. [Key Insights & Observations](#8-key-insights--observations)  
9. [Recommendations & Actionable Steps](#9-recommendations--actionable-steps)  
10. [Power BI Dashboard Preview](#10-power-bi-dashboard-preview)  
11. [Conclusion](#11-conclusion)  
12. [Appendix — SQL Scripts](#12-appendix--sql-scripts)  

---

## 1. Project Overview  

The **Meta Ads Performance Analysis** project focuses on understanding how different marketing campaigns perform across various audiences, platforms, and ad creatives.  
Using **SQL for data preparation** and **Power BI for visualization**, the project uncovers insights that help businesses optimize ad spend, improve targeting accuracy, and enhance overall campaign efficiency.

This analysis evaluates:  
- How effectively each campaign drives impressions, clicks, and conversions  
- Which interest groups respond best to specific ad types  
- The performance differences between platforms (e.g., Facebook, Instagram)  
- Budget utilization and cost-efficiency across campaigns  
- Creative-level behavior (images vs videos, formats, ad types)  

The outcome of this project is a **performance-driven dashboard** that empowers marketing teams to make data-backed decisions, reduce waste in ad spending, and scale high-performing strategies.

--- 

## 2. Business Problem Statement  

Digital marketing teams invest heavily in Meta Ads (Facebook & Instagram), yet they often struggle to understand:

- **Which campaigns are truly performing well?**  
- **Which audience segments drive the highest engagement or conversions?**  
- **Which ad creatives waste budget due to low impressions or low interaction?**  
- **How user behavior varies across days, time periods, platforms, and ad types?**  
- **Where to allocate budget for maximum return on ad spend (ROAS)?**

Without a clear, data-driven understanding of ad performance, businesses risk:

- Overspending on low-performing campaigns  
- Targeting the wrong audience  
- Using creatives that do not resonate  
- Missing opportunities to scale winning ads  
- Making decisions based on assumptions instead of data  

This project aims to solve these challenges by analyzing **ad events, campaign metadata, and audience targeting information** to reveal performance patterns and optimization opportunities.

The goal is to empower marketing stakeholders with actionable insights that improve **engagement, reach, conversion efficiency, and overall ad ROI**.

---

## 3. Analytical Objectives  

This project was designed to systematically evaluate Meta Ads performance using SQL and Power BI.  
The core analytical objectives include:

### 1. Understand Campaign Performance  
- Analyze impressions, clicks, reach, and engagement across all campaigns.  
- Identify top-performing campaigns based on interaction and conversion events.

### 2. Measure User Engagement Behavior  
- Evaluate how users interact with ads (Likes, Comments, Shares, Clicks, Purchases).  
- Track engagement patterns across **days of the week** and **times of the day**.

### 3. Analyze Audience Targeting Effectiveness  
- Compare performance across demographic targeting such as interests, platform, and ad types.  
- Determine which audience segments produce the best interaction or conversion rates.

### 4. Optimize Budget and Resource Allocation  
- Examine how budget distribution impacts impressions and engagement.  
- Highlight campaigns or ads that underperform relative to their spending.

### 5. Identify Improvement Opportunities  
- Detect low-performing creatives, platforms, or targeting clusters.  
- Provide insights to enhance ROAS through data-driven recommendations.

### 6. Build an Interactive Dashboard (Power BI)  
- Allow business users to filter results by **campaign name, target interest, ad type, event type, platform**, and more.  
- Create a visually intuitive analytics environment backed by SQL outputs.

These objectives ensure a complete end-to-end analysis of Meta ad performance, helping marketing teams make informed, data-driven decisions.

---

## 4. Tools & Technologies  

The project uses a combination of data processing, analysis, and visualization tools to deliver a complete Meta Ads performance reporting workflow.

| **Tool** | **Purpose / Usage** |
|-----------|----------------------|
| **SQL (SQL Server)** | Used for importing datasets, cleaning data, transforming tables, joining ads + campaigns + events + users, and calculating all performance metrics (CTR, Engagement Rate, Purchase %, etc.). |
| **Power BI** | Used to build interactive dashboards including gender donut chart, age group bar chart, map visualization, weekly trend, hourly trend, and slicers for Campaign Name, Target Interest, and Selected Metric. |
| **Excel / CSV** | Used for initial review of raw data, understanding fields, and serving as the source file before importing to SQL. |
| **GitHub** | Used for project documentation, version control, storing SQL scripts, Power BI files, and README for portfolio visibility. |

> 🔗 **Integration Flow**:  
> **Excel/CSV → SQL (Cleaning + Modeling) → Power BI (Visualization) → GitHub (Documentation & Portfolio)**

---

## 5. Dataset Overview  

The Meta Ads dataset is composed of multiple interconnected tables that capture ad configuration, user demographics, and real-time ad event interactions. These tables were imported from CSV/Excel into SQL Server for cleaning and transformation.

### 🔹 **Dataset Tables**

| **Table Name** | **Description** | **Key Fields** |
|----------------|------------------|-----------------|
| **ads** | Contains details about each ad served on Meta platforms (Facebook/Instagram). | `ad_id`, `ad_platform`, `ad_type`, `target_gender`, `target_age_group`, `target_interest` |
| **campaigns** | Stores campaign-level information including budgets and start/end dates. | `campaign_id`, `campaign_name`, `total_budget` |
| **users** | Includes demographic data about users targeted or reached by ads. | `user_id`, `gender`, `age`, `country` |
| **ad_events** | Records each user interaction with ads in real-time. | `event_id`, `ad_id`, `user_id`, `timestamp`, `event_type`, `day_of_week`, `time_of_day` |

---

### 🔹 **Types of Events Captured**
`ad_events.event_type` includes:
- **Impression**
- **Click**
- **Share**
- **Comment**
- **Like**
- **Purchase**

---

### 🔹 **Data Structure & Relationships**
- `ads.ad_id` ←→ `ad_events.ad_id`  
  *Links each event to the ad that triggered it.*
- `users.user_id` ←→ `ad_events.user_id`  
  *Links demographic profiles to user behavior.*
- `campaigns.campaign_id` ←→ `ads.campaign_id`  
  *Allows campaign-level budget and performance tracking.*

---

### 🔹 **Total Records Processed**
- **ads:** ~300+ rows  
- **campaigns:** ~100+ rows  
- **users:** ~5,000+ rows  
- **ad_events:** ~100,000+ interaction logs  

> These datasets were cleaned, joined, and prepared using SQL before being loaded into Power BI for modeling and visualization.

---

## 6. Data Preparation & Cleaning (SQL)

Before analysis, all datasets were imported into **SQL Server** for structured cleaning, validation, and transformation.  
This ensured consistency, accuracy, and analytics-ready data before loading into Power BI.

---

### 🔹 **1. Data Import & Table Creation**
All CSV/Excel files were imported into SQL Server and stored as:

- `ads`
- `campaigns`
- `users`
- `ad_events`

Each table was checked for data types, missing values, and primary/foreign keys.

### 🔹 **2. Standardizing Column Names & Data Types**
Ensured consistent formats for joins and calculations:

- Converted timestamps → `DATETIME`
- Converted IDs → `VARCHAR`
- Cleaned numeric values (budgets, impressions, clicks)
- Standardized text fields (gender, ad_type, event_type)

Example:

```sql
ALTER TABLE ad_events
ALTER COLUMN timestamp DATETIME;
```

### 🔹 **3. Handling Missing & Invalid Values**

- Replaced blank gender/age with "Unknown"

- Removed corrupted timestamps

- Checked for null event types

- Ensured every ad_id in events exists in ads
```sql
UPDATE users
SET gender = 'Unknown'
WHERE gender IS NULL OR gender = '';
```
### 🔹 **4. Creating Analytical Columns**
To support visualizations, additional date-time attributes were extracted:
```sql
SELECT 
    *,
    DATENAME(WEEKDAY, timestamp) AS day_of_week,
    DATEPART(HOUR, timestamp) AS time_of_day,
    FORMAT(timestamp, 'yyyy-MM') AS calendar_month,
    DATEPART(WEEK, timestamp) AS week_number
FROM ad_events;
```
> These fields powered: Calendar heatmap, Hourly trend, Weekly trend analysis

---

## 8. Key Insights & Observations  

After analyzing impressions, clicks, engagements, purchases, user demographics, and campaign performance, several important insights emerged. These insights highlight how users interacted with the ads, which audience segments responded best, and where optimization is needed.

### ### **📌 1. Strong Overall Reach but Moderate Engagement Efficiency**
- The ads generated **322K+ impressions**, indicating strong delivery and visibility.
- However, engagement (clicks + comments + shares) accounted for **only ~13.6%** of impressions.
- CTR rounded to **87%** among engagements shows strong performance *once* users interacted.

**Insight:**  
The ads successfully captured views, but only a small share converted into meaningful interactions.

### **📌 2. Clicks Dominated Engagement Activities**
- Clicks: **38K+**  
- Comments: **3.9K**  
- Shares: **1.8K**  

Clicks made up **~87%** of all engagements.

**Insight:**  
Users preferred lightweight interactions (click-through) but were less likely to comment or share, indicating the ads were more *transaction-focused* than *social-engagement-focused*.

### **📌 3. Weak Conversion Behavior (Purchase Rate < 1%)**
- Total purchases: **1,937**  
- Purchase rate remained low compared to impressions and clicks.

**Insight:**  
There is a drop-off between interest (click) and actual conversion (purchase), suggesting:
- Lack of strong call-to-action  
- Landing page experience issues  
- Pricing or product fit concerns  

### **📌 4. Budget Utilization Shows Under-spending & Scaling Opportunity**
- Total campaign budget ≈ **₦3,000,000** (rounded)  
- Actual performance ratio (engagements per ₦ spent) shows room to scale high-performing segments.

**Insight:**  
Campaigns did not fully utilize budget potential; some ad types performed well but lacked sufficient allocation.

### **📌 5. Gender Targeting Showed Clear Bias in Engagement Distribution**
- One gender segment generated significantly higher impressions and interactions.
- Implies that either:
  - Audience interest is skewed, or  
  - Targeting is unevenly distributed.  

**Insight:**  
Future campaigns can rebalance gender targeting to diversify reach.

### **📌 6. Young Adult Age Groups Were the Most Engaged**
- Users aged **18–34** delivered the highest interaction rates.
- Older age groups showed low engagement.

**Insight:**  
Content resonates most with younger demographics; campaigns could create age-specific versions to boost performance.

### **📌 7. Country Heatmap Shows Concentrated Activity in a Few Regions**
- A small number of countries contributed most of the impressions and engagements.
- Some regions showed strong impressions but weak CTR.

**Insight:**  
Campaigns may need localized copy or creative tailored to underperforming regions.

### **📌 8. Clear Seasonal & Weekly Activity Patterns**
- Engagement peaks occurred during:
  - Specific weeks of June & July  
  - Specific hours of the day (morning & evening peaks)  
- Low activity during late nights and mid-month periods.

**Insight:**  
These patterns can guide posting schedules, ad delivery optimization, and budget pacing.

> The Meta Ads campaigns performed strongly in *reach* and *clicks*, but struggled with deeper engagement and conversions. Budget allocation, gender distribution, and age-targeted strategies appear uneven.  Optimizing these levers and tailoring ad creative to high-performing segments could significantly improve campaign effectiveness.

---

## 9. Recommendations & Actionable Steps  

Based on the insights derived from SQL analysis and Power BI visualization, the following recommendations can help improve campaign performance, optimize budget use, and strengthen audience engagement.

### **📌 1. Improve Conversion Funnel Efficiency**
Clicks were high, but purchases remained low.

**Actions:**
- Optimize landing pages for speed, simplicity, and clarity.
- Strengthen call-to-action (CTA) messaging.
- A/B test different product descriptions and pricing.
- Offer incentives (discounts, limited-time offers) to increase conversions.

### **📌 2. Rebalance Gender Targeting**
One gender segment contributed most impressions and engagements.

**Actions:**
- Expand targeting to under-served gender segments.
- Tailor creatives to appeal to both segments.
- Test gender-specific messaging to boost inclusivity and conversion.

### **📌 3. Double Down on High-Performing Age Groups**
Ages **18–34** showed the strongest engagement.

**Actions:**
- Increase budget allocation to this age bracket.
- Create youth-centric creatives and storytelling themes.
- For older age groups, run specialized ads addressing their motivations.

### **📌 4. Strengthen Regional (Country-Level) Strategy**
Engagement was concentrated in a few regions.

**Actions:**
- Localize ad creatives (language, culture, interests).
- Shift budget toward high-performing regions.
- Conduct region-level A/B tests to improve performance in weaker locations.

### **📌 5. Use Best-Performing Time Windows for Delivery**
Engagement patterns show strong peaks in:
- **Morning (8 AM – 11 AM)**
- **Evening (6 PM – 10 PM)**

**Actions:**
- Schedule ads during these windows.
- Reduce spend on low-activity hours (late nights).
- Sync campaign launches with weekly and monthly peak patterns.

### **📌 6. Optimize Budget Allocation Across Campaigns**
Total budget ≈ **₦3M**, but distribution was not performance-driven.

**Actions:**
- Allocate more funds to ad types and platforms with the highest CTR or purchases.
- Reduce budget wastage on low-impact ad formats.
- Adopt a performance-based budget scaling approach.

### **📌 7. Boost Social Engagement (Comments & Shares)**
Clicks dominated engagement, but social interactions were low.

**Actions:**
- Create more interactive content (polls, questions, stories).
- Use emotional or value-driven messaging to encourage sharing.
- Repost user-generated content to build community trust.

### **📌 8. Implement Continuous A/B Testing**
To improve overall ROI:

**Test Variables:**
- Headlines  
- Creatives (image/video)  
- CTA buttons  
- Audience segments  
- Ad placements (Feed, Stories, Reels, etc.)  

Continuous testing will reveal what works and allows scaling winning variations.

### **✨ Final Recommendation Summary**
To strengthen campaign performance:
- Optimize the funnel  
- Refine audience targeting  
- Redistribute budget based on data  
- Localize content  
- Leverage peak activity times  
- Invest in systematic A/B testing  

These steps will increase engagement, boost conversions, and improve overall ROI for Meta advertising campaigns.

---




