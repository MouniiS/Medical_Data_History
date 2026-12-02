show databases;
use project_medical_data_history;
show tables;
describe patients;
describe admissions;
describe doctors;
describe province_names;
select * from patients;
select * from admissions;
select * from doctors;
select * from province_names;

-- 1.First name and Last name of patients whose gender is 'M'
select first_name, last_name, gender
from patients
where gender = 'M';

-- 2.First name and Last name of patients who does not have ellergies
select first_name, last_name
from patients
where allergies is null;

-- 3.First name of patients starts with 'C'
select first_name
from patients
where first_name like 'C%';

-- 4.First name and Last name whose weight is between 100 to 120
select first_name, last_name
from patients
where weight between 100 and 120;

-- 5.Update allergies column of patient table, replace null with 'NKA'
-- update patients set allergies = 'NKA' where allergies is null;
select
    patient_id,
    first_name,
    last_name,
    coalesce(allergies, 'NKA') as allergies
from patients;

-- 6.Show First name and Last name in one column
select concat(first_name, ' ', last_name) as full_name
from patients;

-- 7.Show First name, Last name and full province name
select p.first_name, p.last_name, pn.province_name
from patients as p
left join province_names as pn
on p.province_id = pn.province_id;

-- 8.Number of patients born in 2010
select count(*) as patients_born_in_2010
from patients
where birth_date >= '2010-01-01'
and birth_date < '2011-01-01';

-- 9.Show first name,last name and height of patient with greatest height
select first_name, last_name, height
from patients
where height = (select max(height) from patients);

-- 10. All columns for specified patient ID:1,45,534,879,1000
select * from patients
where patient_id in (1, 45, 534, 879, 1000);

-- 11.Total number of admissions
select count(*) as total_admissions
from admissions;

-- 12.Admissions and discharges on the same date
select * from admissions
where admission_date = discharge_date;

-- 13.Number of admissions for patient 579
select count(*) as admissions_for_patient_579
from admissions
where patient_id = 579;

-- 14.Unique cities in province NS
select distinct city from patients
where province_id = 'NS'
order by city;

-- 15.Patients taller than 160 cm and heavier than 70 kg
select first_name, last_name, birth_date
from patients
where height > 160 and weight > 70;

-- 16.Unique birth years in ascending order
select distinct year(birth_date) as birth_year
from patients
where birth_date is not null
order by birth_year asc;

-- 17.First names occurring exactly once
select first_name from patients
where first_name is not null
group by first_name
having count(*) = 1
order by first_name;

-- 18.First names start and end with s and are at least 6 characters
select patient_id, first_name from patients
where first_name like 's%s'
and char_length(first_name) >= 6;

-- 19.Patients whose admission diagnosis is Dementia
select distinct p.patient_id, p.first_name, p.last_name
from patients as p
inner join admissions as a
on p.patient_id = a.patient_id
where a.diagnosis = 'Dementia';

-- Q20.First names ordered by length, then alphabetically
select first_name from patients
order by char_length(first_name), first_name;

-- Q21.Male and female patient counts in the same row
select
sum(case when gender = 'M' then 1 else 0 end) as male_patients,
sum(case when gender = 'F' then 1 else 0 end) as female_patients
from patients;

-- Q22.Same requirement as Q21 in the source document (duplicate question)
select
count(case when gender = 'M' then 1 end) as male_patients,
count(case when gender = 'F' then 1 end) as female_patients
from patients;

-- Q23.Patient and diagnosis combinations occurring multiple times
select patient_id, diagnosis, count(*) as admission_count
from admissions
group by patient_id, diagnosis
having count(*) > 1
order by admission_count desc, patient_id;

-- 24.Patient count by city, highest first then city ascending
select city, count(*) as total_patients
from patients
group by city
order by total_patients desc, city asc;

-- 25.Names and role for every patient or doctor
select first_name, last_name, 'Patient' as role
from patients
union all
select first_name, last_name, 'Doctor' as role
from doctors;

-- 26.Allergies by popularity by removing NULL
select allergies, count(*) as patient_count
from patients
where allergies is not null
group by allergies
order by patient_count desc, allergies;

-- 27.Patients born in the 1970s, earliest birth date first
select first_name, last_name, birth_date
from patients
where birth_date >= '1970-01-01'
and birth_date < '1980-01-01'
order by birth_date asc;

-- 28.LASTNAME uppercase, firstname lowercase; order by first name descending
select concat(upper(last_name), ',',lower(first_name)) as formatted_name
from patients
order by first_name desc;

-- 29.Province IDs with total patient height >= 7000
select province_id, sum(height) as total_height
from patients
group by province_id
having sum(height) >= 7000
order by total_height desc;

-- 30.Difference between maximum and minimum weight for Maroni
select max(weight) - min(weight) as weight_difference
from patients
where last_name = 'Maroni';

-- 31.Every calendar day (1-31), including days with zero admissions.
select d.day_number,
       count(a.admission_date) as admission_count
from (
    select 1 as day_number union select 2 union select 3
    union select 4 union select 5 union select 6
    union select 7 union select 8 union select 9
    union select 10 union select 11 union select 12
    union select 13 union select 14 union select 15
    union select 16 union select 17 union select 18
    union select 19 union select 20 union select 21
    union select 22 union select 23 union select 24
    union select 25 union select 26 union select 27
    union select 28 union select 29 union select 30
    union select 31
) d
left join admissions a
    on day(a.admission_date) = d.day_number
group by d.day_number
order by admission_count desc, d.day_number asc;

-- 32.Count patients in 10-kg weight bands (100-109 => 100 group)
select floor(weight / 10) * 10 as weight_group,
count(*) as patient_count from patients
where weight is not null
group by floor(weight / 10) * 10
order by weight_group desc;

-- 33.BMI and obesity flag. Assumption: obese means BMI >= 30.
-- Height is stored in centimetres and converted to metres.
select patient_id, weight, height,
case
when height is null or height <= 0 or weight is null then null
when weight / pow(height / 100.0, 2) >= 30 then 1
else 0
end as isObese from patients;

-- 34.Epilepsy patients whose attending doctor's first name is Lisa
select distinct p.patient_id,p.first_name,p.last_name,d.specialty
from patients as p
inner join admissions as a
    on p.patient_id = a.patient_id
inner join doctors as d
    on a.attending_doctor_id = d.doctor_id
where a.diagnosis = 'Epilepsy'
  and d.first_name = 'Lisa';