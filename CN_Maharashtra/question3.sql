SELECT d.district,
       COUNT(*) AS registration_count
FROM maharastra_company_data c
JOIN pincode d ON CAST(regexp_replace(c.Registered_Office_Address, '.*([0-9]{6}).*', '\1') AS INTEGER) = d.pincode
WHERE EXTRACT(YEAR
              FROM c.CompanyRegistrationdate_date) = 2015
GROUP BY d.district
ORDER BY registration_count DESC;