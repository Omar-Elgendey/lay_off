-- Data Cleaning 
USE world_layoffs;


SELECT *
FROM layoffs;

-- 1. remove duplicates
-- 2. standardize data  
-- 3. null or blank values 
-- 4. remove unnecassary columns 


create table layoffs_stagging
like layoffs;

select *
from layoffs_stagging;

insert layoffs_stagging
select* 
from layoffs;

with duplicate_cte as
(
select* ,
row_number() Over(
partition by company, industry, total_laid_off, percentage_laid_off, `date`,stage,country,funds_raised_millions)  as row_num
from layoffs_stagging
)


select *
from duplicate_cte 
where row_num > 1 ;

SELECT *
FROM layoffs_stagging
WHERE company = 'Casper'
;














CREATE TABLE `layoffs_stagging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
   `row_num` int
  
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;




select* 
from layoffs stagging2;


insert into layoffs_stagging2
select* ,
row_number() Over(
partition by company, industry, total_laid_off, percentage_laid_off, `date`,stage,country,funds_raised_millions)  as row_num
from layoffs_stagging;

select* 
from layoffs_stagging2
where row_num > 1;

select* 
from layoffs_stagging2;


-- standraizing data 

select company, (trim(company))
from layoffs_stagging2;

update layoffs_stagging2
set company = trim(company);


select distinct industry 
from layoffs_stagging2
order by 1;

select *
from layoffs_stagging2 
where industry like 'Crypto%';

update layoffs_stagging2 
set industry = 'Crypto'
where industry like 'Crypto%';


select distinct industry 
from layoffs_stagging2;


select distinct location 
from layoffs_stagging2
order by 1; 

select distinct country 
from layoffs_stagging2 ;

 select distinct country, trim(trailing '.' from country)
 from layoffs_stagging2 
 where country like 'United states%' 
 order by 1; 
 
 update layoffs_stagging2 
 set country = trim(trailing '.' from country)
  where country like 'United states%' ; 
  
select `date`,
STR_TO_DATE( `date`,'%m/%d/%Y') 
  from layoffs_stagging;
  
UPDATE layoffs_stagging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y')
WHERE `date` LIKE '%/%/%';



select `date`
from layoffs stagging2;

alter table layoffs_stagging2
modify column `date` date ;

select* 
from layoffs_stagging2;








select * 
from layoffs_stagging2
where total_laid_off is null
and percentage_laid_off is null
or industry = '';

 
 
  select * 
 from  layoffs_stagging2 
 where company like 'Bally%';
 
 select * 
 from  layoffs_stagging2 
 where company = 'Airbnb';
 
 select * 
 from  layoffs_stagging2 as t1
 join   layoffs_stagging2 as t2 
 on t1.company = t2.company
 and t1.location = t2.location
 where (t1.industry is null or t1.industry = '')
 and t2.industry is not null;
 
 
 update layoffs_stagging2
 set industry = null 
 where industry = '';
 
 update layoffs_stagging2 t1
JOIN layoffs_stagging2 t2
  ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL 
  AND t2.industry IS NOT NULL;


select * 
from layoffs_stagging2;

select * 
from layoffs_stagging2
where total_laid_off is null
and percentage_laid_off is null;


delete
from layoffs_stagging2
where total_laid_off is null
and percentage_laid_off is null;

select * 
from layoffs_stagging2;



alter table layoffs_stagging2
drop column row_num;


