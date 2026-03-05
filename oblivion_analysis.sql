-- =============================================================================
-- Sociological Analysis of Digital Consumption
-- The First Week After the Launch of Oblivion Remastered
--
-- Author: Ștefan-Eduard Pârvan et al.
-- Published in: Bulletin of the Transilvania University of Brașov,
--               Series VII, Vol. 18(67) No. 1 – 2025
-- DOI: 10.31926/but.ssl.2025.18.67.1
--
-- Database: PostgreSQL
-- Description:
--   Integrates nine datasets (followers, revenue, reviews, copies sold,
--   average playtime, concurrent users, Google Trends, top-seller rank,
--   Twitch statistics) indexed by date, and computes Pearson correlation
--   coefficients between social and economic indicators.
-- =============================================================================


-- =============================================================================
-- STEP 1: BUILD THE FINAL INTEGRATED TABLE
-- JOIN all nine source tables on the shared date key
-- =============================================================================

WITH daily_trends AS (
    SELECT
        date,
        AVG(interest) AS avg_interest
    FROM google_trends
    GROUP BY date
)

SELECT
    dt.date,
    dt.avg_interest,
    cs.copies,
    r.revenue,
    rv.reviews,
    tsr.topsellerrank,
    tt.estimated_viewers,
    ap.copies AS average_playtime,
    ccu.concurrentusers,
    f.followers
INTO tabela_finala
FROM daily_trends dt
JOIN copies_sold       cs  ON dt.date = cs.date
JOIN revenue           r   ON dt.date = r.date
JOIN reviews           rv  ON dt.date = rv.date
JOIN top_seller_rank   tsr ON dt.date = tsr.date
JOIN twitch_tracker    tt  ON dt.date = tt.date
JOIN average_playtime  ap  ON dt.date = ap.date
JOIN ccu               ccu ON dt.date = ccu.date
JOIN followers         f   ON dt.date = f.date;


-- =============================================================================
-- STEP 2: DESCRIPTIVE STATISTICS
-- =============================================================================

SELECT
    MIN(revenue)          AS min_revenue,
    MAX(revenue)          AS max_revenue,
    AVG(revenue)          AS avg_revenue,
    MIN(reviews)          AS min_reviews,
    MAX(reviews)          AS max_reviews,
    AVG(reviews)          AS avg_reviews,
    MIN(copies)           AS min_copies,
    MAX(copies)           AS max_copies,
    AVG(copies)           AS avg_copies,
    MIN(followers)        AS min_followers,
    MAX(followers)        AS max_followers,
    AVG(followers)        AS avg_followers,
    MIN(concurrentusers)  AS min_ccu,
    MAX(concurrentusers)  AS max_ccu,
    AVG(concurrentusers)  AS avg_ccu
FROM tabela_finala;


-- =============================================================================
-- STEP 3: PEARSON CORRELATION COEFFICIENTS
-- Blau (1964) — Social Exchange Theory
-- =============================================================================

-- Reviews <-> Revenue (r = 0.99)
SELECT CORR(revenue, reviews) AS corr_reviews_revenue
FROM tabela_finala;

-- Concurrent Users <-> Reviews (r = 0.42)
SELECT CORR(concurrentusers, reviews) AS corr_ccu_reviews
FROM tabela_finala;

-- Playtime <-> Concurrent Users (r = 0.31)
SELECT CORR(average_playtime, concurrentusers) AS corr_playtime_ccu
FROM tabela_finala;


-- =============================================================================
-- Bourdieu (1979) — Symbolic Capital
-- =============================================================================

-- Followers <-> Copies Sold (r = 0.59)
SELECT CORR(followers, copies) AS corr_followers_copies
FROM tabela_finala;

-- Top-Seller Rank <-> Revenue (r = 0.84)
SELECT CORR(topsellerrank, revenue) AS corr_rank_revenue
FROM tabela_finala;


-- =============================================================================
-- Weber (1922) — Rational Action
-- =============================================================================

-- Concurrent Users <-> Copies Sold
SELECT CORR(concurrentusers, copies) AS corr_ccu_copies
FROM tabela_finala;

-- Reviews <-> Copies Sold
SELECT CORR(reviews, copies) AS corr_reviews_copies
FROM tabela_finala;


-- =============================================================================
-- Simmel (1904) — Fashion Theory (volatility of popularity)
-- =============================================================================

-- Google Trends <-> Revenue (negative)
SELECT CORR(avg_interest, revenue) AS corr_trends_revenue
FROM tabela_finala;

-- Google Trends <-> Followers (r = -0.93)
SELECT CORR(avg_interest, followers) AS corr_trends_followers
FROM tabela_finala;

-- Estimated Viewers (Twitch) <-> Copies Sold (r = -0.83)
SELECT CORR(estimated_viewers, copies) AS corr_viewers_copies
FROM tabela_finala;


-- =============================================================================
-- STEP 4: FULL CORRELATION MATRIX (all key indicators)
-- =============================================================================

SELECT
    CORR(revenue,           reviews)          AS rev_reviews,
    CORR(revenue,           copies)           AS rev_copies,
    CORR(revenue,           followers)        AS rev_followers,
    CORR(revenue,           topsellerrank)    AS rev_rank,
    CORR(revenue,           avg_interest)     AS rev_trends,
    CORR(revenue,           estimated_viewers)AS rev_viewers,
    CORR(reviews,           copies)           AS reviews_copies,
    CORR(reviews,           concurrentusers)  AS reviews_ccu,
    CORR(followers,         copies)           AS followers_copies,
    CORR(avg_interest,      followers)        AS trends_followers,
    CORR(estimated_viewers, copies)           AS viewers_copies,
    CORR(average_playtime,  concurrentusers)  AS playtime_ccu,
    CORR(concurrentusers,   copies)           AS ccu_copies
FROM tabela_finala;
