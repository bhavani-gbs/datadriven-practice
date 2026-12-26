select 
  lower(page_url),
  count(*)
  from page_views
  group by lower(page_url)
  order by count(*) desc
