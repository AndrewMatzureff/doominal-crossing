CREATE TYPE subreddit_name AS ENUM ('AnimalCrossing', 'Doom');
CREATE TABLE doom (
	-- subreddit,id,title,ups,downs,upvote_ratio,total_awards_received,num_comments,created_utc,url,filename
	subreddit				subreddit_name
	, id					varchar			PRIMARY KEY
	, title					varchar
	, ups					integer
	, downs					integer
	, upvote_ratio			numeric
	, total_awards_received	integer
	, num_comments			integer
	, created_utc			numeric
	, url					varchar
	, filename				varchar
);
CREATE TABLE animal_crossing (
	-- subreddit,id,title,ups,downs,upvote_ratio,total_awards_received,num_comments,created_utc,url,filename
	subreddit				subreddit_name
	, id					varchar			PRIMARY KEY
	, title					varchar
	, ups					integer
	, downs					integer
	, upvote_ratio			numeric
	, total_awards_received	integer
	, num_comments			integer
	, created_utc			numeric
	, url					varchar
	, filename				varchar
);
COPY doom(subreddit, id, title, ups, downs, upvote_ratio, total_awards_received, num_comments, created_utc, url, filename)
FROM 'C:\Users\Public\doom_crossing_dataset.csv'
DELIMITER ','
CSV HEADER;
COPY animal_crossing(subreddit, id, title, ups, downs, upvote_ratio, total_awards_received, num_comments, created_utc, url, filename)
FROM 'C:\Users\Public\animal_crossing_dataset.csv'
DELIMITER ','
CSV HEADER;
