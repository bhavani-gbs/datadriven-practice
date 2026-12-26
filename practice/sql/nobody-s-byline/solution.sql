select creator_id
from content_items
group by creator_id
having count(*)>=4 and creator_id is not null;
