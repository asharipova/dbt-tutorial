WITH fct_reviews AS (
    SELECT listing_id, review_date FROM {{ ref("fct_reviews") }}
),

dim_listings_cleansed AS (
    SELECT listing_id, created_at FROM {{ ref("dim_listings_cleansed") }}
)
SELECT * 
  FROM fct_reviews f, dim_listings_cleansed lc
 WHERE f.listing_id = lc.listing_id
   AND f.review_date <= lc.created_at

/* 
SELECT * FROM {{ ref('dim_listings_cleansed') }} l
INNER JOIN {{ ref('fct_reviews') }} r
USING (listing_id)
WHERE l.created_at >= r.review_date
*/