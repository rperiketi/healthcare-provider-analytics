SELECT state,
       providers_2019_lfl,
       providers_2024_lfl,
       providers_change_pct_2019_24_lfl
FROM mart_state_gap
WHERE providers_2019_lfl IS NULL
   OR providers_2024_lfl IS NULL
   OR providers_2019_lfl <= 0
   OR providers_2024_lfl < 0
   OR providers_change_pct_2019_24_lfl IS NULL
   OR providers_change_pct_2019_24_lfl < -100
   OR providers_2019_lfl > providers_2019
   OR providers_2024_lfl > providers_2024;
