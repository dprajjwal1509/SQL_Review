WITH top_activities AS (
    SELECT CompanyIndustrialClassification
    FROM maharastra_company_data
    WHERE EXTRACT(YEAR FROM CompanyRegistrationdate_date) >= 2015
    GROUP BY CompanyIndustrialClassification
    ORDER BY COUNT(*) DESC
    LIMIT 5
)
SELECT 
    EXTRACT(YEAR FROM c.CompanyRegistrationdate_date) AS reg_year,
    c.CompanyIndustrialClassification,
    COUNT(*) AS registrations
FROM maharastra_company_data c
JOIN top_activities t 
    ON c.CompanyIndustrialClassification = t.CompanyIndustrialClassification
WHERE EXTRACT(YEAR FROM c.CompanyRegistrationdate_date) >= 2015
GROUP BY reg_year, c.CompanyIndustrialClassification
ORDER BY reg_year, c.CompanyIndustrialClassification;
