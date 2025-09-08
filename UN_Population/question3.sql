with saarc(country) as (
                        values ('Afghanistan'), ('Bangladesh'), ('Bhutan'), ('India'), ('Maldives'), ('Nepal'), ('Pakistan'), ('Sri Lanka'))
select p.year,
       sum(p.population)
from population p
join saarc s on p.country = s.country
group by p.year
order by p.year;