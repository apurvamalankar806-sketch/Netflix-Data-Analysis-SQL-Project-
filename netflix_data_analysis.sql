-- ==============================
-- NETFLIX DATA ANALYSIS PROJECT
-- ==============================

Create database netflix_project;
use netflix_project;
show tables;

create table netflix(
show_id varchar(10),
type varchar(10),
title varchar(100),
director varchar(100),
cast text,
country varchar(100),
date_added varchar(100),
realease_year int,
rating varchar(100),
duration varchar(100),
listed_in varchar(100),
descriptions text);

select * from netflix;

select count(*) from netflix;

-- ===============================================
-- 1.CONTENT DISTRIBUTION OF NETFLIX DATASET:
-- ===============================================
select type, count(*) as total from netflix group by type;
-- insight:==========================================================================
-- The dataset contains 55 Movies and 45 TV Shows.
-- This shows a slight dominance of movies,
-- indicating Netflix still leans more toward film content in this sample.
-- ==================================================================================

-- ==================================================
-- 2.TOP PRODUCING COUNTRIES IN THE DATASET:
-- ==================================================
select country, count(*) as total from netflix 
where country is not null
group by country 
order by total desc
limit 5;
-- insight:=========================================================================
-- The United States (17 titles) leads content production by a large margin.
-- A large portion of the dataset contains missing country values, 
-- which may reduce the reliability of geographical analysis.
-- =================================================================================

-- ======================================================
-- 3.CONTENT GROWTH OVER YEARS:
-- ======================================================
select realease_year, count(*) as growth
from netflix 
group by realease_year
order by realease_year desc
limit 5;
-- insight:==============================================================
-- There is a rapid increase in content in recent years, 
-- especially in 2021, reflecting aggressive platform expansion.
-- ======================================================================

-- ==================================
-- 4.DISTRIBUTION OF CONTENT RATINGS:
-- ==================================
select rating, count(*) as total 
from netflix
group by rating
order by total desc;
-- insight:======================================================
-- There is a rapid increase in content in recent years, 
-- especially in 2021, reflecting aggressive platform expansion.
-- ==============================================================

-- ===========================================================
-- 5.MOVIES HAVING LONGER DURATION(>120 MINS)
-- ===========================================================
select title,duration
from netflix
where type='Movie'
and duration like '%min'
and cast(substring_index(duration, ' ', 1)as unsigned)>120
ORDER BY CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) DESC;
-- insight:======================================================
-- Most long-duration movies fall between 120–170 minutes, 
-- suggesting a standard upper range for extended film content.
-- ==============================================================