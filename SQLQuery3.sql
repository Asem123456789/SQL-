
;With New_table AS (
SELECT  Year (f.order_date) Years ,
        p.product_name , 
		SUM (f.sales_amount) as total_sales
FROM [gold.fact_sales] f
LEFT JOIN [gold._products] p
on f.product_key = p.product_key
where  f.order_date is not null
GROUP BY year (f.order_date)  , p.product_name
)
select  Years,
        product_name,
		total_sales,
		AVG(total_sales) over (partition by product_name) as avg_sales ,
case 
  when total_sales - AVG (total_sales) over (partition by product_name) > 0 then 'Above AVG'
  when total_sales - AVG (total_sales) over (partition by product_name) < 0 then 'Below AVG'
  when total_sales - AVG (total_sales) over (partition by product_name) = 0 then 'IN AVG'

end AS Sales_Status , 
LAG(total_sales) over  (partition by product_name order by Years) as Yearly_Sales,
case
    when total_sales - LAG(total_sales) over  (partition by product_name order by Years) > 0 then 'Increas'
	when total_sales - LAG(total_sales) over  (partition by product_name order by Years) < 0 then 'Decrease'
	else 'No Change'
end Yearly_progre
from New_table ;





