# Project Objective
In the world of E-Commerce marketing and user conversion rates are everything. I went through 9300+ rows of data to find out the funneling of users through different stages of their shopping experience and therefore find out which marketing channel bring in the best leads, and what are the conversion rates in each step of shopping experience and the revenue per viewer.

# The Tech Stack & Techniques
- Database: MySQL

- Core Techniques: Common Table Expressions (CTEs), Conditional Aggregation (MIN(CASE WHEN...)), Cohort Grouping, Date-Time Mathematics (TIMESTAMPDIFF), and Data Pivoting.

- The Dataset: A raw event log containing 9,381 user interactions across the last 30 days.

# Key Business Insights

1. The retention from checkout to purchase is of 80+%. This indicates that payment flow is frictionless.
      - Recommendation: Checkout page is perfectly fine no need to redesign it.

2. Data shows social media derives bulk of our viewers (~30%) it has the lowest views to purchase ratio of only 6.93% whereas email has had only 10% of our viewers but the highest views to purchase ratio of 33.91%.
      - Recommendation: Marketing Budget should be reallocated from social media to email marketing. Also capture the email of social media visitors.

3. We found our Average order value of 108 USD. 
      - Recommendation: Strict limits on marketing and Customer Acquisition Cost must be set in order to record profit per order value. 

4. The viewing to purchase time was found to be ~25 Minutes.
      - Recommendation: It is relatively average and a better and smooth cart to purchase experience/flow can reduce this and increase our conversion rate.

# How to Run the Code
- Clone this repository.
- Load user_events.csv into your SQL environment.
- Execute the CTEs found in Sales Funnel.sql sequentially.


