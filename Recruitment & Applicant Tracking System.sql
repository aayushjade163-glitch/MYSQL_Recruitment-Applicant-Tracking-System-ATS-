/*
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL PROJECT
												Recruitment & Applicant Tracking System(ATS)
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/

CREATE DATABASE ATS_Recruitment;
USE ATS_Recruitment;


-- Companies Table
CREATE TABLE companies (
    company_id INT NOT NULL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL UNIQUE,
    industry VARCHAR(60) NOT NULL,
    company_size VARCHAR(15) NOT NULL,
    headquarters_city VARCHAR(50) NOT NULL,
    company_type VARCHAR(30) NOT NULL,

    CHECK (company_size IN ('Small', 'Medium', 'Large', 'Enterprise'))
) ENGINE = InnoDB;


-- Candidates Table
CREATE TABLE candidates (
    candidate_id INT NOT NULL PRIMARY KEY,
    candidate_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    highest_qualification VARCHAR(20) NOT NULL,
    specialisation VARCHAR(80) NOT NULL,
    years_of_experience TINYINT UNSIGNED NOT NULL,
    current_city VARCHAR(50) NOT NULL,
    primary_skill_area VARCHAR(60) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,

    CHECK (gender IN ('Male', 'Female')),
    CHECK (years_of_experience BETWEEN 0 AND 20)
) ENGINE = InnoDB;


-- Jobs Table
CREATE TABLE jobs (
    job_id INT NOT NULL PRIMARY KEY,
    company_id INT NOT NULL,
    job_title VARCHAR(80) NOT NULL,
    department VARCHAR(60) NOT NULL,
    job_location VARCHAR(50) NOT NULL,
    employment_type VARCHAR(15) NOT NULL,
    experience_min TINYINT UNSIGNED NOT NULL,
    experience_max TINYINT UNSIGNED NOT NULL,
    salary_min INT UNSIGNED NOT NULL COMMENT 'Annual salary in INR',
    salary_max INT UNSIGNED NOT NULL COMMENT 'Annual salary in INR',
    posted_date DATE NOT NULL,
    job_status VARCHAR(10) NOT NULL,
    openings SMALLINT UNSIGNED NOT NULL,

    FOREIGN KEY (company_id) REFERENCES companies(company_id),

    CHECK (employment_type IN ('Full-Time', 'Part-Time', 'Contract', 'Internship')),
    CHECK (job_status IN ('Open', 'Closed', 'Filled', 'Paused')),
    CHECK (experience_min <= experience_max),
    CHECK (experience_max <= 20),
    CHECK (salary_min > 0 AND salary_min < salary_max),
    CHECK (openings > 0),
    CHECK (YEAR(posted_date) = 2025)
) ENGINE = InnoDB;


-- Applications Table
CREATE TABLE applications (
    application_id INT NOT NULL PRIMARY KEY,
    candidate_id INT NOT NULL,
    job_id INT NOT NULL,
    applied_date DATE NOT NULL,
    application_source VARCHAR(30) NOT NULL,
    application_stage VARCHAR(15) NOT NULL,
    application_score TINYINT UNSIGNED NOT NULL,

    UNIQUE (candidate_id, job_id),

    FOREIGN KEY (candidate_id) REFERENCES candidates(candidate_id),
    FOREIGN KEY (job_id) REFERENCES jobs(job_id),

    CHECK (application_source IN (
        'Campus Placement',
        'Company Website',
        'Employee Referral',
        'Indeed',
        'LinkedIn',
        'Naukri',
        'Recruitment Agency'
    )),

    CHECK (application_stage IN (
        'Applied',
        'Screening',
        'Assessment',
        'Interview',
        'Offer',
        'Hired',
        'Rejected',
        'Withdrawn'
    )),

    CHECK (application_score BETWEEN 0 AND 100),
    CHECK (YEAR(applied_date) = 2025)
) ENGINE = InnoDB;


-- Interviews Table
CREATE TABLE interviews (
    interview_id INT NOT NULL PRIMARY KEY,
    application_id INT NOT NULL,
    interview_round VARCHAR(30) NOT NULL,
    interview_mode VARCHAR(15) NOT NULL,
    scheduled_date DATE NOT NULL,
    interview_result VARCHAR(10) NOT NULL,
    interviewer_role VARCHAR(50) NOT NULL,

    UNIQUE (application_id, interview_round),

    FOREIGN KEY (application_id) REFERENCES applications(application_id),

    CHECK (interview_round IN (
        'Recruiter Screening',
        'Technical Assessment',
        'Technical Interview',
        'Managerial Interview',
        'HR Interview',
        'Final Interview'
    )),

    CHECK (interview_mode IN ('Online', 'Offline', 'Telephonic')),
    CHECK (interview_result IN ('Pass', 'Fail', 'On Hold', 'Pending')),
    CHECK (YEAR(scheduled_date) = 2025)
) ENGINE = InnoDB;


-- Offers Table
CREATE TABLE offers (
    offer_id INT NOT NULL PRIMARY KEY,
    application_id INT NOT NULL UNIQUE,
    offer_date DATE NOT NULL,
    offered_salary INT UNSIGNED NOT NULL,
    offer_status VARCHAR(10) NOT NULL,
    acceptance_date DATE DEFAULT NULL,

    FOREIGN KEY (application_id)
        REFERENCES applications(application_id),

    CHECK (offer_status IN ('Accepted', 'Declined', 'Pending')),
    CHECK (offered_salary > 0),
    CHECK (YEAR(offer_date) = 2025),

    CHECK (
        (offer_status = 'Accepted'
            AND acceptance_date IS NOT NULL
            AND acceptance_date >= offer_date)
        OR
        (offer_status IN ('Declined', 'Pending')
            AND acceptance_date IS NULL)
    )
) ENGINE = InnoDB;


/*
----------------------------------------------
24 BUSINESS INSIGHTS
----------------------------------------------
*/
-- Q1. How many companies are registered in the ATS system, and how are they distributed across different industries?
--     Concepts: COUNT(), GROUP BY, ORDER BY
select 
	industry, 
	count(company_id) as total_companies 
from companies
group by industry
order by total_companies desc;


-- Q2. Which companies have posted the highest number of jobs?
--     Concepts: INNER JOIN, COUNT(), GROUP BY, ORDER BY
select 
	c.company_name, 
	count(j.job_id) as total_jobs
from companies c
inner join jobs j
on c.company_id = j.company_id
group by c.company_id, c.company_name
order by total_jobs desc;


-- Q3. How many jobs are currently Open, Closed, Filled and Paused?
--     Concepts: GROUP BY, COUNT()
select 
	job_status, 
	count(job_id) as total_jobs 
from jobs
group by job_status;


-- Q4. Which departments have the highest number of job postings?
--     Concepts: GROUP BY, COUNT(), ORDER BY
select 
	department, 
	count(job_id) as total_jobs
from jobs
group by department 
order by total_jobs desc;


-- Q5. What is the average salary range across different job roles
--     and employment types?
--     Concepts: GROUP BY, AVG(), MIN(), MAX()
select 
	job_title, 
	employment_type, 
	avg(salary_max) as average_max_salary, 
	avg(salary_min) as average_min_salary
from jobs
group by job_title, employment_type
order by average_max_salary desc;


-- Q6. How many jobs were posted each month during 2025?
--     Concepts: MONTH(), COUNT(), GROUP BY
select 
	month(posted_date) as posting_date,
	count(job_id) as total_jobs
from jobs
group by MONTH(posted_date)
order by posting_date;


/*
================================================================================
2. CANDIDATE ANALYSIS
================================================================================
*/
-- Q7. How are candidates distributed across different educational qualifications and skill areas?
--     Concepts: GROUP BY, COUNT(), ORDER BY
select 
	highest_qualification, 
	primary_skill_area, 
	count(candidate_id) as total_candidates
from candidates
group by highest_qualification, primary_skill_area
order by total_candidates desc;


-- Q8. Which cities have the highest number of registered candidates?
--     Concepts: GROUP BY, COUNT(), ORDER BY
select 
	current_city,
    count(candidate_id) as total_candidates
from candidates
group by current_city
order by total_candidates desc;


-- Q9. How are candidates distributed across different experience levels?
--     Concepts: CASE, COUNT(), GROUP BY
select
	case
		when years_of_experience between 0 and 2
			then "Fresher (0-2 Years)"
		when years_of_experience between 3 and 5
			then "Junior (3-5 Years)"
		when years_of_experience between 6 and 10
			then "Mid-Level (6-10 Years)"
		else "Senior (Above 10 Years)"
		end as experience_level,
        
	count(candidate_id) as total_candidates
from candidates
group by experience_level
order by total_candidates desc;


/*
================================================================================
3. APPLICATION ANALYSIS
================================================================================
*/
-- Q10. How many applications were received each month during 2025?
--      Concepts: MONTH(), COUNT(), GROUP BY
select 
	month(applied_date) as application_month, 
    count(application_id) as total_applications
from applications
group by month(applied_date)
order by application_month;
 

-- Q11. Which recruitment sources generated the highest number of candidate applications?
--      Concepts: GROUP BY, COUNT(), ORDER BY
select 
	application_source, 
	count(application_id) as total_application
from applications
group by application_source
order by total_application desc;


-- Q12. What is the current distribution of applications across different recruitment stages?
--      Concepts: GROUP BY, COUNT(), ORDER BY
select application_stage, count(application_id) as total_application
from applications
group by application_stage
order by total_application desc;


-- Q13. Which job positions received the highest number of applications?
--      Concepts: INNER JOIN, GROUP BY, COUNT(), ORDER BY, LIMIT
select 
    j.job_title,
    a.job_id,
    count(a.application_id) as total_application
from jobs j
inner join applications a
on j.job_id = a.job_id
group by j.job_id, j.job_title
order by total_application desc
limit 10;


-- Q14. Which candidates have applied for multiple job positions?
--      Concepts: GROUP BY, COUNT(), HAVING
select
	candidate_id,
    count(application_id) as total_application
from applications
group by candidate_id
having total_application > 1
order by total_application desc;

-- Q15. Which recruitment sources generated the highest number of successful hires?
--      Concepts: JOIN, CASE, SUM(), GROUP BY
select 
	application_source,
	sum(
		case
			when application_stage = "Hired" then 1
            else 0
		end
	) as successful_hires
from applications
group by application_source
order by successful_hires desc;


-- Q16. What is the average application score across different recruitment stages?
--      Concepts: AVG(), GROUP BY
select 
	application_stage, 
	avg(application_score) as average_application_score
from applications
group by application_stage
order by average_application_score desc;

/*
================================================================================
4. INTERVIEW ANALYSIS
================================================================================
*/
-- Q17. How many interviews were conducted in each interview round and what were their respective results?
--      Concepts: GROUP BY, COUNT(), CASE
select 
	interview_round, 
	interview_result, 
	count(interview_id) as total_interviews
from interviews
group by interview_round, interview_result
order by interview_round;

-- Q18. What is the interview pass percentage for each interview round?
--      Concepts: CASE, SUM(), COUNT(), GROUP BY
select 
	interview_round, 
    count(interview_id) as total_interviews,
    sum(
		case
			when interview_result = "Pass" then 1
            else 0
		end
	) as total_passed,
    
	round(
		sum(
			case
				when interview_result = "Pass" then 1
				else 0
			end
		) * 100.0 / nullif(
        sum(
			case
				when interview_result in ("Pass", "Fail") then 1
				else 0
			end
		),
        0
	),
    2
) as pass_percentage
from interviews
group by interview_round
order by pass_percentage desc;
	

-- Q19. Which interview mode was used most frequently?
--      Concepts: GROUP BY, COUNT(), ORDER BY
select 
	interview_mode, 
    count(interview_id) as total_interviews
from interviews
group by interview_mode
order by total_interviews desc;


/*
================================================================================
5. OFFER AND HIRING ANALYSIS
================================================================================
*/
-- Q20. How many offers were Accepted, Declined and Pending?
--      Concepts: GROUP BY, COUNT()
select 
	offer_status, 
	count(offer_id) as total_offers
from offers
group by offer_status;

-- Q21. What is the overall offer acceptance rate?
--      Concepts: CASE, SUM(), COUNT(), percentage calculation
select
    count(offer_id) AS total_offers,
    sum(
        case
            when offer_status = 'Accepted' then 1
            else 0
        end
    ) as accepted_offers,

    round(
        sum(
            case
                when offer_status = 'Accepted' then 1
                else 0
            end
        ) * 100.0 / nullif(
            sum(
                case
                    when offer_status in ('Accepted', 'Declined') then 1
                    else 0
                end
            ),
            0
        ),
        2
    ) as acceptance_rate
from offers;
			
            
-- Q22. What is the average salary offered across different job roles?
--      Concepts: INNER JOIN, AVG(), GROUP BY
SELECT
    j.job_title,
    round(
        avg(o.offered_salary),
        2
    ) as average_offered_salary
from offers o
inner join applications a
on o.application_id = a.application_id
inner join jobs j
on a.job_id = j.job_id
group by j.job_title
order by average_offered_salary desc;


-- Q23. What is the average time taken to hire a candidate, from initial application to successful hiring?
--      Concepts: JOIN, DATEDIFF(), AVG()
select
    round(
        avg(
        datediff(
                o.acceptance_date,
                a.applied_date
            )
        ),
        2
    ) as average_hiring_days
from applications a
inner join offers o
on a.application_id = o.application_id
where o.offer_status = 'Accepted';


/*
================================================================================
6. ADDITIONAL BUSINESS ANALYSIS
================================================================================
*/
-- Q24. Which job positions received more applications than the average number of applications per job?
--      Concepts: JOIN, Subquery, AVG(), GROUP BY, HAVING
select 
	j.job_title, 
    count(a.application_id) as total_applications
from jobs j
inner join applications a 
on j.job_id = a.job_id
group by j.job_id, j.job_title
having count(a.application_id) > (
	select avg(application_count) 
    from (
		select count(application_id) as application_count 
        from applications 
        group by job_id
        ) as job_application_summary
)
order by total_applications desc;