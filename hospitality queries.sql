-- Hospitality analysis

-- 1) Total bookings by Booking status
SELECT 
    booking_status,
    COUNT(*) AS total_bookings
FROM fact_booking
GROUP BY booking_status;

-- 2) Total revenue generated and how much was actually realized
SELECT
    SUM(revenue_generated) AS total_revenue_generated,
    SUM(revenue_realized) AS total_revenue_realized,
    SUM(revenue_generated - revenue_realized) AS revenue_loss
FROM fact_booking;

-- 3) Occupancy Rate Analysis
SELECT
    a.property_id,
    SUM(a.successful_bookings) AS total_successful_bookings,
    SUM(a.capacity) AS total_capacity,
    ROUND(
        SUM(a.successful_bookings) * 100.0 / SUM(a.capacity), 2
    ) AS occupancy_rate_percentage
FROM fact_aggregated_bookings a
GROUP BY a.property_id;

-- 4) Booking Trend Over Time
SELECT
    booking_date,
    COUNT(*) AS total_bookings
FROM fact_booking
GROUP BY booking_date
ORDER BY booking_date;

-- 5) Cancellation Rate & Reasons
SELECT
    cancellation_reason,
    COUNT(*) AS cancelled_bookings
FROM fact_booking
WHERE booking_status = 'Cancelled'
GROUP BY cancellation_reason
ORDER BY cancelled_bookings DESC;

-- 6) Revenue by Room Category
SELECT
    room_category,
    SUM(revenue_realized) AS total_revenue
FROM fact_booking
GROUP BY room_category
ORDER BY total_revenue DESC;

-- 7) Loyalty Member Behavior
    SELECT
    is_loyalty_member,
    COUNT(*) AS total_bookings,
    ROUND(AVG(stay_duration), 2) AS avg_stay_duration,
    ROUND(AVG(revenue_realized), 2) AS avg_revenue
FROM fact_booking
GROUP BY is_loyalty_member;
 

-- 8) Booking Channel Effectiveness
SELECT
    booking_channel,
    COUNT(*) AS total_bookings,
    SUM(revenue_realized) AS total_revenue
FROM fact_booking
GROUP BY booking_channel
ORDER BY total_revenue DESC;


-- 9) Stay Duration vs Revenue
SELECT
    stay_duration,
    COUNT(*) AS total_bookings,
    ROUND(AVG(revenue_realized), 2) AS avg_revenue
FROM fact_booking
GROUP BY stay_duration
ORDER BY stay_duration;

-- 10) Total revenue 
SELECT
    SUM(revenue_generated) AS total_revenue_generated
FROM fact_booking;
