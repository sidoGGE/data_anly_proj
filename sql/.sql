create or replace view retail.table_joined as 
select 
  sl.date,
  dayname(date) as dy_of_wk,
  sl.shop_name,
  sl.customers,
  sl.sales_usd,
  sl.sales_usd/sl.customers as sales_per_customer,
  sr.pct_male,
  sr.pct_female,
  sr.pct_family,
  sr.pct_single,
  w.avg_temp_f,
  w.precip_in,
  w.is_rain,  
  w.humidity_pct

from retail.sales sl

left join retail.survey as sr 
using(date)

left join retail.weather as w
using(date);
select * from retail.table_joinedd;
