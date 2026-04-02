# 📊 Marketing & Funnel Analysis for an E-Commerce Business

### Panashe Sofa
### This project was completed as part of the Data Science & Analytics Internship at Future Interns.

## 🚀 Project Overview
This project analyses the marketing funnel and conversion performance of an e-commerce business using transactional event data. The goal was to identify where customers drop out of the shopping journey, which channels and categories drive the most revenue, and when purchases are most likely to occur.
The analysis was completed using MySQL for data querying and Power BI for visualisation.

## 🎯 Objectives
- To analyze the complete marketing funnel from impressions to conversions 
- To identify stages where maximum drop-offs occur 
- To evaluate performance of different marketing channels 
- To measure key metrics like revenue, CTR, CPC, and ROI 
- To compare performance across regions and products

## 📂 Dataset 
- **Source**: Funnel Analysis Data (CSV)
- **Period**: December 2025 to January 2026
- **Total Records**: 21,409 events
- **Total Users**: 10,000
- **Columns**: User ID, Session ID, Event Time, Event, Device, Region, Channel, Product Category, Revenue, Bonus Flag
The Funnel tracks four stages of the customer journey:
  Browse → Add to Cart → Checkout → Purchase

## 🛠 Tools Used
- **MySQL** - Data cleaning, querying, views, CTEs
- **Power BI** - Dashboard & Visualisations
- **DAX** - (Data Analysis Expressions for KPIs & Metrics)

## 📈 Analysis Summary
#### 1. KPI Summary
   | Metric | Value |
   |---|---|
   | Total Revenue | $277,323 |
   | Total Users | 10,000 |
   | Total Purchasers | 1,004 |
   | Overall Conversion Rate | 10.04% |
   | Average Order Value | $276.22 |
#### 2. Funnel Dropoff
   | Stage | Users Lost |
   |---|---|
   | Browse → Cart | 3,051 |
   | Cart → Checkout | 3,493 |
   | Checkout → Purchase | 2,452 |
#### 3. Product Category
   | Category | Conversion Rate | Revenue |
   |---|---|---|
   | Electronics | 11% | $62,938 |
   | Fashion | 11% | $58,075 |
   | Sports | 10% | $55,856 |
   | Beauty | 9.5% | $50,353 |
   | Home | 9.3% | $50,100 |
   
## 🔍 Key Business Insights
1. **Funnel Drop-off** - The biggest leak in the funnel occurs at the Cart to Checkout stage where 3,493 users dropped off, followed by Browse to Cart at 3,051 and Checkout to Purchase at 2,452. The business is losing the most customers at the Cart to Checkout transition suggesting friction in the checkout process.
2. **Product Category** - Electronics leads in both revenue ($62,938) and conversion rate (11%), making it the strongest performing category. Home is the weakest on both metrics (9.3% conversion, $50,100 revenue) and requires more marketing attention.
3. **Marketing Channel** - Google Ads drives the most revenue at $73,862 making it the most effective marketing channel. All four channels perform within a narrow range (9.5%–10.6% conversion), suggesting consistent traffic quality across sources.
4. **Device** - Desktop generates the most revenue at 35.51% ($98,472) followed closely by Tablet at 34.12% ($94,620). Mobile lags behind at 30.37% ($84,231), suggesting potential checkout friction on smaller screens that should be investigated.
5. **Peak Purchase Times** - Revenue peaked in December 2025, aligning with the December shopping season with the highest spikes occurring around mid-month. January 2026 shows a strong recovery trend. Late night hours (around 23:00pm) recorded the most purchases, suggesting customers prefer shopping after work hours.

## 💡 Business Recommendations
1. Fix the Cart to Checkout drop-off. Investigate what is causing 3,493 users to abandon their carts. Consider simplifying the checkout process, removing mandatory account creation, or adding trust signals.
2. Optimise mobile checkout. Fix mobile UX to unlock significant additional revenue.
3. Double down on Electronics. Highest conversion and strong revenue. Increase marketing budget and inventory focus here.
4. Schedule campaigns in December evenings. Peak purchases happen in December around 11pm. Email and paid ad campaigns should target these windows.
5. Investigate Home category underperformance. Lowest conversion and revenue despite similar user volume to other categories. Review pricing, product descriptions and competition.

## 📸 Dashboard Preview
![Marketing and funnel analysis](Dahboard_Screenshot.png)
