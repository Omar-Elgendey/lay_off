-- EDA


select *
 from layoffs_stagging2;
 
 
 select max(total_laid_off), max(percentage_laid_off)
 from layoffs_stagging2;
 
 
SELECT company,
       SUM(total_laid_off) AS total_laid_off
FROM layoffs_stagging2
GROUP BY company
ORDER BY total_laid_off DESC;


select min(`date`), max(`date`) 
from layoffs_stagging2;


SELECT industry,
       SUM(total_laid_off) AS total_laid_off
FROM layoffs_stagging2
GROUP BY industry
order by 2 desc;

select * 
from layoffs_stagging2;

SELECT country,
       SUM(total_laid_off) AS total_laid_off
FROM layoffs_stagging2
GROUP BY country
ORDER BY 2 DESC;

SELECT  year(`date`),
       SUM(total_laid_off) AS total_laid_off
FROM layoffs_stagging2
GROUP BY year(`date`)
ORDER BY 1 DESC;

 
 SELECT company,
       SUM(percentage_laid_off) 
FROM layoffs_stagging2
GROUP BY company
ORDER BY 2 DESC;


 SELECT company,
       avg(percentage_laid_off) 
FROM layoffs_stagging2
GROUP BY company
ORDER BY 2 DESC;

SELECT SUBSTRING(`date`, 1, 7) AS month,
       SUM(total_laid_off)
FROM layoffs_stagging2
where substring(`date`,1,7) is not null
GROUP BY month
order by 1 asc;


WITH rolling_total AS (
    SELECT DATE_FORMAT(`date`, '%Y-%m') AS month,
           SUM(total_laid_off) AS total_off
    FROM layoffs_stagging2
    WHERE `date` IS NOT NULL
    GROUP BY DATE_FORMAT(`date`, '%Y-%m')
)
SELECT month,
       SUM(total_off) OVER (ORDER BY month) AS rolling_total
FROM rolling_total
ORDER BY month;


 select company, year(`date`), sum(total_laid_off)
 from layoffs_stagging2
 group by company,year(`date`)
 order by 3 desc;
 
 with company_year (company, years, total_laid_off) as 
 (
  select company, year(`date`), sum(total_laid_off)
 from layoffs_stagging2
 group by company,year(`date`)
) , company_year_rank as
 (select * , dense_rank() over( partition by years order by total_laid_off desc) as ranking 
 from company_year
 where years is not null) 
 
select * 
from company_year_rank
where raning <= 5;
 