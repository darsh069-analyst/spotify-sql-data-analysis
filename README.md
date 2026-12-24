# Spotify Data Analysis using SQL

## About the Project

As part of my Data Analytics journey, I wanted to work on a project where I could practise SQL beyond basic queries and understand how it can be used to explore real-world datasets.

This project focuses on analysing a Spotify dataset containing information about artists, tracks, albums, audio characteristics, streams and audience engagement.

The main objective was to work with structured data, explore different musical attributes and answer analytical questions using SQL.

## Dataset Overview

The dataset contains information related to:

- Artists and track names.
- Albums and album types.
- Danceability, energy and acousticness.
- Loudness, tempo and liveness.
- Track duration.
- Spotify streams and YouTube views.
- Likes and comments.
- Licensing and official video information.

## Tools & Technologies

- **PostgreSQL** – Database management and querying.
- **SQL** – Data exploration, manipulation and analysis.
- **pgAdmin 4** – Writing and executing SQL queries.

## Project Workflow

### 1. Database Creation

Created a table named `spotify` with appropriate data types to store track information, audio characteristics and engagement metrics.

### 2. Exploratory Data Analysis (EDA)

Before moving into the analytical questions, I explored the dataset to understand its structure and identify potential data quality issues.

This included:

- Counting the total number of records.
- Identifying unique artists and albums.
- Exploring different album types.
- Checking minimum and maximum track duration.
- Identifying tracks with zero duration.
- Removing records with zero duration.
- Exploring available streaming platform categories.

### 3. Data Analysis

The project contains 15 analytical questions covering different aspects of music and audience engagement.

Some of the questions I worked on include:

- Which tracks have more than one billion streams?
- Which artists have the highest number of tracks?
- What is the average danceability of tracks in each album?
- Which tracks have the highest energy levels?
- How many comments were received on licensed tracks?
- Which tracks have more Spotify streams than YouTube streams?
- What are the top three most-viewed tracks for each artist?
- Which tracks have above-average liveness scores?
- How does energy vary across albums?

## SQL Concepts Practised

Throughout this project, I worked with both basic and intermediate SQL concepts:

| SQL Concept | Application |
|---|---|
| SELECT & WHERE | Filtering relevant records |
| DISTINCT | Identifying unique values |
| GROUP BY | Grouping tracks, artists and albums |
| ORDER BY | Sorting analytical results |
| Aggregate Functions | COUNT, SUM, AVG, MAX and MIN |
| CASE WHEN | Conditional aggregation |
| COALESCE | Handling null values |
| Subqueries | Comparing individual values with aggregated results |
| CTE | Breaking complex queries into readable steps |
| Window Functions | Ranking tracks within each artist |
| DENSE_RANK() | Identifying top-performing tracks |

## What I Learned

One thing I focused on during this project was understanding how to approach a problem before writing the actual SQL query.

Instead of just retrieving data, I tried to break down each question, identify the relevant columns and decide which SQL functions would help produce the required result.

Working with subqueries, CTEs and window functions helped me understand how more complex analytical questions can be solved using SQL.

## Project Structure

```text
Spotify-SQL-Analysis/
│
├── spotifyDB_queries_and_solutions.sql
│
└── README.md
```

## How to Run the Project

1. Open PostgreSQL and pgAdmin 4.
2. Create a new database named `spotifyDB`.
3. Open the provided SQL file.
4. Execute the table creation query.
5. Import the Spotify dataset into the `spotify` table.
6. Run the exploratory and analytical queries.

## Future Improvements

- Complete the remaining analytical queries.
- Refine album-level aggregation queries.
- Explore relationships between audio characteristics and popularity.
- Analyse artist and track engagement in greater detail.
- Create an interactive dashboard using Power BI.

---

**Project Focus:** SQL | PostgreSQL | Data Analytics | Exploratory Data Analysis
