select u.username,
  min(t.transaction_date) as first_purchase,
  max(t.transaction_date) as latest_purchase,
  round(sum(t.total_amount),2)as lifetime_spend
from users u join transactions t on u.user_id=t.user_id
group by u.user_id,u.username
order by u.username asc
