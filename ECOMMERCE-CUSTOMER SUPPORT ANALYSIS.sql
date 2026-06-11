CREATE TABLE support_requests (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    order_number VARCHAR(50) primary key,
    issue_type VARCHAR(50),
    priority VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
select * from support_requests;


/*/total support requests*/
select count(*) as total_cus_reports from support_requests;

/*. How many requests are there for each issue type?*/
select issue_type, count(*) as request_count 
from support_requests group by issue_type order by request_count desc;

/* How many requests are High, Medium, and Low priority?*/
update support_requests
set priority = lower(priority);
select priority ,count(*) from support_requests 
group by priority order by priority desc;

/*Which customers submitted the most requests? */
select full_name, count(*) as total_requests
from support_requests group by full_name order by total_requests desc;

/* Which issue type generates the most support requests?*/
select issue_type, count(*) as requests
from support_requests group by issue_type order by requests desc
limit 1;

/* Which customers raised High Priority requests?*/
select full_name, email, issue_type from support_requests
where priority = 'high';

/* How many requests were submitted for each combination of issue type and priority? */
select issue_type, priority, count(*) as requests from support_requests
group by issue_type, priority order by requests desc;

