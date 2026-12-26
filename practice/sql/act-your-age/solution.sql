SELECT
  u.age_bucket,
  sum(a.revenue) as total_revenue
FROM users u join ad_impressions a on u.user_id=a.user_id
where age_bucket is not null and revenue is not null
group by u.age_bucket
order by sum(a.revenue) desc
