WITH asean(country) AS (
                        VALUES ('Brunei Darussalam'), ('Cambodia'), ('Indonesia'), ('Lao People''s Democratic Republic'), ('Malaysia'), ('Myanmar'), ('Philippines'), ('Singapore'), ('Thailand'), ('Vietnam'))
select p.country,
       p.population
from population p
join asean a on p.country = a.country
where year = 2014
order by p.population