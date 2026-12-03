-- Query 1: 80/20 Pareto Catalog Concentration

WITH ranked_tracks AS (
    SELECT
        track_name,
        artist_name,
        genre,
        catalog_cohort,
        stream_count,
        est_gross_revenue,
        ROW_NUMBER() OVER (ORDER BY est_gross_revenue DESC) AS revenue_rank,
        COUNT(*) OVER () AS total_tracks,
        SUM(est_gross_revenue) OVER (
            ORDER BY est_gross_revenue DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) / SUM(est_gross_revenue) OVER () AS cumulative_rev_share
    FROM music_clean
)
SELECT
    ROUND(MAX(revenue_rank) * 100.0 / MAX(total_tracks), 2) AS pct_of_tracks_driving_80pct_rev,
    MAX(revenue_rank) AS top_track_count,
    MAX(total_tracks) AS total_catalog_tracks
FROM ranked_tracks
WHERE cumulative_rev_share <= 0.80;

-- Query 2: Cohort Performance by Genre

SELECT
    genre,
    catalog_cohort,
    COUNT(*) AS track_count,
    ROUND(SUM(est_gross_revenue), 2) AS total_est_revenue,
    ROUND(AVG(avg_monthly_revenue), 2) AS avg_monthly_rev_per_track
FROM music_clean
GROUP BY genre, catalog_cohort
HAVING COUNT(*) >= 10
ORDER BY total_est_revenue DESC
LIMIT 15;
