--Look at tables to see how formated
SELECT * FROM forum_posts LIMIT 5;
SELECT * FROM forum_accounts LIMIT 5;

-- search using clues 2048 and dad
cat > query.sql << 'EOF'
SELECT *
FROM forum_posts
WHERE
    date BETWEEN '2048-01-01' AND '2048-12-31'
    AND content ILIKE '%emptystack%'
    AND content ILIKE '%dad%'

-- usename is 'smart-money-44, find details
SELECT *
FROM forum_accounts
WHERE username = 'smart-money-44'; 

-- Real name Brad Steele, find accounts with Last name
SELECT *
FROM forum_accounts
WHERE last_name = 'Steele';

--Find all accounts in emptystack_accounts with the same last name
SELECT *
FROM emptystack_accounts
WHERE last_name = 'Steele';

-- Only one with both is Andrew : triple-cart-38 : password456
--Got the Database sql

-- Find the message that mentions a project with self-driving taxis.
SELECT *
FROM emptystack_messages
WHERE 
body ILIKE '%self-driving%'
OR body ILIKE '%project%';

--It was your-boss-99, password triple-cart-38 Search for his account
SELECT *
FROM emptystack_accounts
WHERE username = 'your-boss-99'

--First name Skyler password notagaincarter
-- Get the ID of the project from emptystack_projects
SELECT *
FROM emptystack_projects
WHERE code = 'TAXI'

-- id = 'DczE0v2b'

--Shutdown Complete!