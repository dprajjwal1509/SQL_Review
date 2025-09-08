select extract(year from CompanyRegistrationdate_date) as year, count(*)
from maharastra_company_data
group by year
order by year;