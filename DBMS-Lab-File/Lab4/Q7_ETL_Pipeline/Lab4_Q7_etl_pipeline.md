# Lab 4 Q7: ETL Pipeline for Analytics
- **Extract & Data Lake Stage:** Scheduled incremental batch extracts raw `posts` and `likes` JSON documents as-is into `lake_posts_raw` and `lake_likes_raw` (schema-on-read).
- **Transform Stage:** Applies Q3 `$match`, `$group`, and `$lookup` aggregation logic in batch to compute daily totals.
- **Data Warehouse Stage:** Loads clean, structured records into `warehouse_daily_engagement { date, totalPosts, totalLikes, totalComments, avgLikesPerPost }` (schema-on-write).
- **Analyst Report:** Daily Engagement Trend chart plotting `totalLikes` and `avgLikesPerPost` chronologically.
- **Distinction:** A **Data Lake** stores raw, unmodified schema-on-read data cheaply for reprocessing, whereas a **Data Warehouse** stores cleaned, pre-aggregated schema-on-write metrics optimized for fast BI reporting.
