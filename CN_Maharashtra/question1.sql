SELECT capital_range,
       company_count
FROM
    (SELECT CASE
                WHEN authorizedcapital <= 100000 THEN '<= 1L'
                WHEN authorizedcapital > 100000
                     AND authorizedcapital <= 1000000 THEN '1L to 10L'
                WHEN authorizedcapital > 1000000
                     AND authorizedcapital <= 10000000 THEN '10L to 1Cr'
                WHEN authorizedcapital > 10000000
                     AND authorizedcapital <= 100000000 THEN '1Cr to 10Cr'
                ELSE '> 10Cr'
            END AS capital_range,
            COUNT(*) AS company_count
     FROM maharastra_company_data
     GROUP BY capital_range) AS t
ORDER BY CASE
             WHEN capital_range = '<= 1L' THEN 1
             WHEN capital_range = '1L to 10L' THEN 2
             WHEN capital_range = '10L to 1Cr' THEN 3
             WHEN capital_range = '1Cr to 10Cr' THEN 4
             WHEN capital_range = '> 10Cr' THEN 5
         END;
    