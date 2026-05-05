# Netflix-Data-Analysis-SQL-Project-
Analyzed a Netflix dataset using SQL to derive insights on content distribution, audience ratings, production trends, and duration patterns.

## Project Overview
This project analyzes a Netflix dataset using SQL to uncover insights about content distribution, ratings, production countries, and trends over time.

## Tools & Technologies
* SQL (MySQL Workbench)
* Dataset: Netflix Titles (CSV)

## Dataset Description
The dataset contains information about Netflix content, including:
* Show ID
* Type (Movie / TV Show)
* Title
* Director & Cast
* Country
* Release Year
* Rating
* Duration
* Genre

## Key Analysis & Insights

### Content Distribution
* The dataset contains **55 Movies** and **45 TV Shows**
* Movies slightly dominate the dataset

### Top Producing Countries
* The **United States** leads content production
* Other major contributors include Japan, India, and the United Kingdom
* A large portion of data has **missing country values**, which may affect accuracy

### Content Growth Over Years
* Significant increase in content observed in recent years
* Peak observed around **2021**, indicating rapid platform expansion

### Content Ratings Distribution
* Majority of content is rated **TV-MA**
* Indicates a strong focus on **mature audience content**

### Duration Analysis
* Long-duration movies mostly fall between **120–170 minutes**
* Represents typical upper range for extended films

## Limitations
* Dataset is relatively small (~100 records)
* Missing values (especially in country column) may impact insights
* Results may not represent the complete Netflix library

## Conclusion
This project demonstrates SQL-based data analysis, including:
* Data exploration
* Aggregation using `GROUP BY`
* Filtering and sorting
* Extracting meaningful insights from structured data
