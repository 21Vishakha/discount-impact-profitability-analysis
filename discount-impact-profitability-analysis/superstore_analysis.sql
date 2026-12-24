
 -- ===== Setup checks =====
SELECT COUNT(*) FROM superstore;

SELECT * FROM superstore LIMIT 5;

SELECT
    MIN(order_date) AS first_order,
    MAX(order_date) AS last_order,
    MIN(discount) AS min_discount,
    MAX(discount) AS max_discount,
    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) AS loss_rows
FROM superstore;


-- Q1: For each year, show total sales, total profit, and profit margin %
select order_year,
       round(sum(sales)::numeric, 2) as total_sales,
       round(sum(profit)::numeric, 2) as total_profit,
       round((sum(profit)/sum(sales)*100)::numeric, 2) as profit_margin_pct
from superstore
group by order_year
order by order_year;


-- Q2: For each sub-category (with its category), show total sales, total profit,
--     and profit margin %, with the lowest profit at the top
select category,
       sub_category,
       round(sum(sales)::numeric, 2) as total_sales,
       round(sum(profit)::numeric, 2) as total_profit,
       round((sum(profit)/sum(sales)*100)::numeric, 2) as profit_margin_pct
from superstore
group by category, sub_category
order by total_profit asc;


-- Q3: Group orders into discount bands (0%, 1-20%, 21-40%, Above 40%).
--     For each band show number of rows, total profit, and average profit per row
select
    case
        when discount = 0 then '0%'
        when discount <= 0.2 then '1-20%'
        when discount <= 0.4 then '21-40%'
        else 'Above 40%'
    end as discount_band,
    count(*) as num_rows,
    round(sum(profit)::numeric, 2) as total_profit,
    round(avg(profit)::numeric, 2) as avg_profit
from superstore
group by discount_band
order by discount_band;


-- Q4: For each exact discount value, show number of rows, total profit,
--     and average profit per row. Where does avg profit turn negative?
select
    discount,
    count(*) as num_rows,
    round(sum(profit)::numeric, 2) as total_profit,
    round(avg(profit)::numeric, 2) as avg_profit
from superstore
group by discount
order by discount;


-- Q5: For each category, compare orders with discount up to 20% vs above 20%:
--     number of rows, total profit, average profit per row
select
    category,
    case
        when discount <= 0.2 then 'Up to 20%'
        else 'Above 20%'
    end as discount_group,
    count(*) as num_rows,
    round(sum(profit)::numeric, 2) as total_profit,
    round(avg(profit)::numeric, 2) as avg_profit
from superstore
group by category, discount_group
order by category, discount_group;


-- Q6: For orders with discount above 20%, show each sub-category (with its category),
--     number of rows, and total profit, biggest losses first
select
    category,
    sub_category,
    count(*) as num_rows,
    round(sum(profit)::numeric, 2) as total_profit
from superstore
where discount > 0.2
group by category, sub_category
order by total_profit asc;


-- Q7: For orders with discount above 20%, show each market with number of rows
--     and total profit, biggest losses first
select
    market,
    count(*) as num_rows,
    round(sum(profit)::numeric, 2) as total_profit
from superstore
where discount > 0.2
group by market
order by total_profit asc;


-- Q8: What-if: what would total profit be if every discount was capped at 20%?
--     Show actual profit vs capped profit in one row
select
    round(sum(profit)::numeric, 2) as actual_profit,
    round(sum(
        case
            when discount > 0.2 then (sales / (1 - discount)) * (1 - 0.2) - (sales - profit)
            else profit
        end
    )::numeric, 2) as capped_profit
from superstore;


-- Q9: For each category and each discount band, show number of rows
--     and average profit per row (break-even per category)
select
    category,
    case
        when discount = 0 then '0%'
        when discount <= 0.2 then '1-20%'
        when discount <= 0.4 then '21-40%'
        else 'Above 40%'
    end as discount_band,
    count(*) as num_rows,
    round(avg(profit)::numeric, 2) as avg_profit
from superstore
group by category, discount_band
order by category, discount_band;