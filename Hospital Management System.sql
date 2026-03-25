USE  hospital;

-- Q1 Find total number of appointments.
SELECT COUNT(*) AS total_appointments
FROM appointments;

-- Q2 Show all treatments and their cost
SELECT treatment_id,cost
FROM treatments;

-- Q3 Display doctor names and their speecialization.
SELECT doctor_id, specialization
FROM doctors;

-- Q4 Display billing records sorted by amount(descending)
SELECT*
FROM billing
ORDER BY amount DESC;
 
 -- Q5 Find doctor-wise appointment count.
SELECT doctor_id,
COUNT(*)AS appointment_count
FROM appointments
Group BY doctor_id;

--  Q6 Find patient-wise total billing amount.
SELECT patient_id, 
SUM(amount) AS total_bill
From billing 
Group BY patient_id;

-- Q7  Doctors who have appointments
 SELECT* FROM doctors
 WHERE doctor_id IN(SELECT doctor_id
 FROM appointments
 );

-- Q8 Find the patient who generated the highest total who generated the highest total renvenue.
SELECT patient_id, 
SUM(amount) AS total_bill
FROM billing 
GROUP BY patient_id
ORDER BY total_bill DESC
LIMIT 1;


-- Q9 Find second highest bill amount.
 SELECT MAX(amount) AS second_highest 
FROM billing
WHERE amount<(SELECT MAX(amount) FROM billing);

-- Q10 Patients who visited more than 2 times
SELECT patient_id,Count(*) AS visit_count
FROM appointments
GROUP BY patient_id 
HAVING COUNT(*)>2;

-- Q11 Find patient-wise total billing greater than 10,000.
SELECT patient_id, SUM(amount) AS total_bill
FROM billing
GROUP BY patient_id
HAVING SUM(amount)>10000;

-- Q12 Find appointments where billing amount amount is above average.
SELECT* 
FROM billing WHERE amount>(SELECT AVG(amount)
FROM billing
);

-- Q13 Patient name with appointment date.
SELECT p.patient_id,a.appointment_date
FROM appointments a
JOIN patients p
ON a.patient_id = p.patient_id;
 
 -- Q14 Doctor name with appointment date.
 SELECT d.doctor_id,a.appointment_date
 FROM appointments a
 JOIN DOCTORS d 
 ON a.doctor_id = d.doctor_id;
 
 -- Q15 Most Expensive Treatment
 SELECT* FROM treatments
 WHERE cost =(
 SELECT MAX(cost)
 FROM treatments
 );  
 
 
