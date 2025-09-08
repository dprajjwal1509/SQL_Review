create database un_population
Create table population(country varchar(50),
                                year int, population bigint);


\copy population
from '/tmp/country_pop.csv'
DELIMITER ',' CSV HEADER;