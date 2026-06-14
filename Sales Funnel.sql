SELECT * FROM user_events;


-- Defining sales funnel and different stages

WITH funnel_stage AS
( SELECT 
COUNT(DISTINCT CASE WHEN event_type="page_view" then user_id END) AS stage_1_views ,
COUNT(DISTINCT CASE WHEN event_type="add_to_cart" then user_id END) AS stage_2_cart ,
COUNT(DISTINCT CASE WHEN event_type="checkout_start" then user_id END) AS stage_3_checkout ,
COUNT(DISTINCT CASE WHEN event_type="payment_info" then user_id END) AS stage_4_payment ,
COUNT(DISTINCT CASE WHEN event_type="purchase" then user_id END) AS stage_5_purchase

 FROM user_events
 where event_date> DATE_SUB('2026-02-03', INTERVAL 30 DAY)
 )

-- Conversion Rates/ Funelling rates 
 
SELECT
	stage_1_views,

	stage_2_cart,

	ROUND((100 * stage_2_cart ) / stage_1_views,2) AS view_to_cart,

	stage_3_checkout,

	ROUND((100 * stage_3_checkout ) / stage_2_cart,2) AS cart_to_checkout,

	stage_4_payment,

	ROUND((100 * stage_4_payment) / stage_3_checkout,2) AS checkout_to_payment,

	stage_5_purchase,

	ROUND((100 * stage_5_purchase) / stage_4_payment,2) AS payment_to_purchase

FROM funnel_stage;


-- Funnel By source

SELECT * FROM user_events;
SELECT DISTINCT traffic_source FROM user_events;

WITH Source_Funnel AS
(
SELECT
	traffic_source,
	COUNT(DISTINCT CASE WHEN event_type="page_view" then user_id END) AS views ,
	COUNT(DISTINCT CASE WHEN event_type="add_to_cart" then user_id END) AS cart ,
    COUNT(DISTINCT CASE WHEN event_type="purchase" then user_id END) AS purchase
FROM user_events
Group BY traffic_source)

SELECT 
	traffic_source,
    views,
    cart,
    purchase,
    ROUND((100*cart)/views,2) as views_to_cart,
    ROUND((100*purchase)/cart,2) as cart_to_purchase,
    ROUND((100*purchase)/views,2) as views_to_purchase



 FROM Source_Funnel;
    
-- time to conversion analysis

SELECT * FROM user_events;

WITH Funnel_time AS
(
SELECT user_id,
MIN(CASE WHEN event_type="page_view" THEN event_date END) AS view_timestamp,
MIN(CASE WHEN event_type="add_to_cart" THEN event_date END) AS cart_timestamp,
MIN(CASE WHEN event_type="purchase" THEN event_date END) AS purchase_timestamp

FROM user_events
where event_date> DATE_SUB('2026-02-03', INTERVAL 30 DAY)  							-- Last 30 days data
GROUP BY user_id
HAVING MIN(CASE WHEN event_type="purchase" THEN event_date END) IS NOT NULL			-- Only data of users that went through all stages of funnel

)

SELECT 
	COUNT(*) as converted_users,
	ROUND(AVG(timestampdiff(Minute,view_timestamp,cart_timestamp)),2) as view_to_cart,
	ROUND(AVG(timestampdiff(Minute,cart_timestamp,purchase_timestamp)),2) as cart_to_purchase,
	ROUND(AVG(timestampdiff(Minute,view_timestamp,purchase_timestamp)),2) as view_to_purchase


FROM funnel_time;

-- REVENUE FUNNEL ANALYSIS

Select * from user_events;

WITH Funnel_revenue AS
(
SELECT 
COUNT(DISTINCT CASE WHEN Event_type="page_view" THEN event_id END) AS total_viewers,
COUNT(DISTINCT CASE WHEN event_type="purchase" THEN event_id END) AS total_buyers,
SUM(amount) as total_revenue
FROM user_events
WHERE event_date > date_sub('2026-02-03', INTERVAL 30 DAY)
)

SELECT 
total_viewers,
total_buyers,
ROUND(total_revenue,2),
ROUND((total_revenue/total_viewers),2) as revenue_per_view,
ROUND((total_revenue/total_buyers),2) as average_order_value
FROM Funnel_revenue;