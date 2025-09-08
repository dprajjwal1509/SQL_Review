WITH asean(country) AS (
  VALUES
    ('Brunei Darussalam'),
    ('Cambodia'),
    ('Indonesia'),
    ('Lao People''s Democratic Republic'),
    ('Malaysia'),
    ('Myanmar'),
    ('Philippines'),
    ('Singapore'),
    ('Thailand'),
    ('VietNam')
)
SELECT p.year, p.country, p.population
FROM population p
JOIN asean a ON p.country = a.country
WHERE p.year BETWEEN 2004 AND 2014
ORDER BY p.year, p.country;
