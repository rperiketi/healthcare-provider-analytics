SELECT state, access_gap_score FROM mart_state_gap
WHERE access_gap_score IS NULL
   OR access_gap_score NOT BETWEEN 0 AND 100
   OR unmet_need_pct IS NULL
   OR providers_per_100k_2020_22 IS NULL;
