CREATE DATABASE machine_failure_project;
USE machine_failure_project;

RENAME TABLE `ai4i2020` TO machine_data;

select * from machine_data;
describe machine_data;

ALTER TABLE machine_data
RENAME COLUMN `ï»¿UDI` TO UDI;

SELECT COUNT(*) AS total_records
FROM machine_data;
#Checking Missing Values

SELECT
    COUNT(*) AS total_records,
    SUM(UDI IS NULL) AS missing_UDI,
    SUM(`Product ID` IS NULL) AS missing_product_id,
    SUM(Type IS NULL) AS missing_type,
    SUM(`Air temperature [K]` IS NULL) AS missing_air_temp,
    SUM(`Process temperature [K]` IS NULL) AS missing_process_temp,
    SUM(`Rotational speed [rpm]` IS NULL) AS missing_speed,
    SUM(`Torque [Nm]` IS NULL) AS missing_torque,
    SUM(`Tool wear [min]` IS NULL) AS missing_tool_wear,
    SUM(`Machine failure` IS NULL) AS missing_failure
FROM machine_data;

#Check Unique Values

select count(*) as total_records ,
	   count(distinct UDI) as unique_UDI
from machine_data;

# HOW MANY MACHINES HAVE EXPERIENCED FAILURE?

select count(*) as failed_machines
from machine_data 
where `Machine failure` = 1;

#WHAT PERCENTAGE OF MACHINES EXPERIENCED FAILURE?

select round(avg(`Machine failure`)*100,2) as failure_percentage
from machine_data;

#WHICH FAILURE MODE IS RESPONSIBLE FOR MACHINE FAILURE?

select sum(TWF) as tool_wear_failures,
       sum(HDF) as heat_dissipation_failure,
       sum(PWF) as power_failure,
       sum(OSF) as overstrain_failure,
       sum(RNF) as random_failure
from machine_data
where `Machine failure` = 1;

#DOES MACHINE TYPE AFFECT THE LIKELIHOOD OF MACHINE FAILURE

select Type,
       count(*) as total_machines,
       sum(`Machine failure`) as failed_machines,
       round(avg(`Machine failure`)*100,2) as failure_rate
from machine_data
group by Type
order by failure_rate Desc;


# FIND THE TOP 5 MACHINES WITH THE HIGHEST TOOL WEAR WITHIN EACH MACHINE TYPE.


WITH ranked_machines AS (
    SELECT
        UDI,
        `Product ID`,
        Type,
        `Tool wear [min]`,
        DENSE_RANK() OVER (
            PARTITION BY Type
            ORDER BY `Tool wear [min]` DESC
        ) AS wear_rank
    FROM machine_data
)
SELECT *
FROM ranked_machines
WHERE wear_rank <= 5
ORDER BY Type, wear_rank;



#IDENTIFY MACHINES WITH MULTIPLE FAILURE INDICATORS

select UDI,
       `Product ID`,
       Type,
       TWF,
       HDF,
       PWF,
       OSF,
       RNF,
       (TWF + HDF + PWF + OSF + RNF) as failure_indicators 
from machine_data
where ( TWF + HDF+ PWF + OSF + RNF ) > 1 
order by failure_indicators desc;


# Which machines show unusual operating conditions compared with machines of the same type?

SELECT
    Type,
    ROUND(AVG(`Torque [Nm]`), 2) AS average_torque
FROM machine_data
GROUP BY Type
ORDER BY Type;


/* Are there records where the overall machine failure label conflicts with the individual failure-mode indicators?
 Are there unusual or incomplete records that need investigation? */

SELECT
    UDI,
    `Product ID`,
    Type,
    `Machine failure`,
    TWF,
    HDF,
    PWF,
    OSF,
    RNF
FROM machine_data
WHERE
    (
        `Machine failure` = 1
        AND (TWF + HDF + PWF + OSF + RNF) = 0
    )
    OR
    (
        `Machine failure` = 0
        AND (TWF + HDF + PWF + OSF + RNF) > 0
    );
    
    
 #based on above query checking conflicted records in RNF column. 
 
    SELECT
    RNF,
    `Machine failure`,
    COUNT(*) AS record_count
FROM machine_data
WHERE RNF = 1
GROUP BY RNF, `Machine failure`;

#calculate mismatch count on all failure mode columns

SELECT
    'TWF' AS failure_mode,
    SUM(CASE WHEN TWF = 1 AND `Machine failure` = 0
        THEN 1 ELSE 0 END) AS mismatch_count
FROM machine_data

UNION ALL

SELECT
    'HDF',
    SUM(CASE WHEN HDF = 1 AND `Machine failure` = 0
        THEN 1 ELSE 0 END)
FROM machine_data

UNION ALL

SELECT
    'PWF',
    SUM(CASE WHEN PWF = 1 AND `Machine failure` = 0
        THEN 1 ELSE 0 END)
FROM machine_data

UNION ALL

SELECT
    'OSF',
    SUM(CASE WHEN OSF = 1 AND `Machine failure` = 0
        THEN 1 ELSE 0 END)
FROM machine_data

UNION ALL

SELECT
    'RNF',
    SUM(CASE WHEN RNF = 1 AND `Machine failure` = 0
        THEN 1 ELSE 0 END)
FROM machine_data;

/* investigated the 18 RNF-mismatch records by comparing their air temperature, process temperature, rotational speed, torque and
 tool wear to identify any unusual measurement patterns or potential anomalies.*/
 
SELECT
    UDI,
    `Product ID`,
    Type,
    `Air temperature [K]`,
    `Process temperature [K]`,
    `Rotational speed [rpm]`,
    `Torque [Nm]`,
    `Tool wear [min]`,
    RNF,
    `Machine failure`
FROM machine_data
WHERE RNF = 1
AND `Machine failure` = 0
ORDER BY UDI;

#Finding Failure Records where all failure modes are 0
SELECT
    COUNT(*) AS total_records,
    SUM(RNF) AS total_RNF,
    SUM(`Machine failure`) AS total_failures,
    SUM(CASE
        WHEN `Machine failure` = 1
        AND (TWF + HDF + PWF + OSF + RNF) = 0
        THEN 1 ELSE 0
    END) AS failures_without_mode
FROM machine_data;

/* further investigated records where Machine failure = 1 but all failure-mode indicators (TWF, HDF, PWF, OSF and RNF) were zero.
 compared their temperature, rotational speed, torque and tool-wear measurements to identify unusual values, potential 
 inconsistencies and possible failure patterns.*/
 
SELECT
    UDI,
    `Product ID`,
    Type,
    `Air temperature [K]`,
    `Process temperature [K]`,
    `Rotational speed [rpm]`,
    `Torque [Nm]`,
    `Tool wear [min]`,
    `Machine failure`,
    TWF, HDF, PWF, OSF, RNF
FROM machine_data
WHERE `Machine failure` = 1
AND (TWF + HDF + PWF + OSF + RNF) = 0
ORDER BY UDI;


/* ### Analysis: Failure Label Consistency Audit

Out of 10,000 records, 27 potential inconsistencies were identified between the overall machine failure label and 
the individual failure-mode indicators.

- 18 records had RNF = 1 but Machine failure = 0.
- 9 records had Machine failure = 1, while all five failure-mode indicators were 0.
- No similar mismatches were found for TWF, HDF, PWF or OSF.

These 27 records represent 0.27% of the dataset. The findings highlight a potential inconsistency in the failure 
labelling, particularly involving the RNF indicator. */



#Does the likelihood of machine failure increase as tool wear increases, and does this pattern differ across machine types L, M and H?



WITH wear_groups AS (
    SELECT
        UDI,
        Type,
        `Tool wear [min]`,
        `Machine failure`,
        NTILE(4) OVER (
            PARTITION BY Type
            ORDER BY `Tool wear [min]`
        ) AS wear_quartile
    FROM machine_data
)

SELECT
    Type,
    wear_quartile,
    COUNT(*) AS total_machines,
    SUM(`Machine failure`) AS failed_machines,
    ROUND(
        AVG(`Machine failure`) * 100, 2
    ) AS failure_percentage
FROM wear_groups
GROUP BY Type, wear_quartile
ORDER BY Type, wear_quartile;


/* Analysis: Machine Failure Across Tool-Wear Quartiles

Machines were divided into four tool-wear quartiles separately for each machine type. The highest tool-wear quartile (Q4) 
recorded the highest failure rate across all three types. Type L showed the strongest increase, with an 8.73% failure rate, 
followed by Type M at 4.41% and Type H at 3.60%. 
These findings indicate an association between higher tool wear and increased machine failure, particularly among Type L machines. */



#Which machines have not failed yet but should be prioritised for preventive maintenance based on their tool wear?


SELECT
    UDI,
    `Product ID`,
    Type,
    `Tool wear [min]`,
    `Torque [Nm]`,
    `Rotational speed [rpm]`
FROM machine_data
WHERE `Machine failure` = 0
ORDER BY `Tool wear [min]` DESC
LIMIT 20;


/* ### Analysis: High Tool-Wear Machines Without Recorded Failure

The analysis identified the 20 non-failed machines with the highest accumulated tool wear. 
The visible records showed tool-wear values ranging from approximately 235 to 246 minutes, 
with Type L machines appearing most frequently. These machines represent potential candidates for preventive inspection, 
as they have accumulated substantial tool wear without recording a failure. */


#When machines fail, which combinations of failure modes occur together most frequently?

SELECT
    TWF,
    HDF,
    PWF,
    OSF,
    RNF,
    COUNT(*) AS failure_records
FROM machine_data
WHERE `Machine failure` = 1
GROUP BY
    TWF,
    HDF,
    PWF,
    OSF,
    RNF
ORDER BY failure_records DESC;


/* The analysis identified 11 distinct combinations of failure indicators among 339 failed records. 
HDF was the most frequent standalone failure mode, occurring in 106 records, followed by PWF (80), OSF (78) and TWF (42). 
The most common overlapping combination was PWF and OSF, appearing in 11 records. Overall, 
most failed records involved a single recorded failure mode, while multiple failure-mode combinations were relatively uncommon.
 Additionally, 9 records had no individual failure-mode indicator despite being labelled as machine failures.*/
 
 
 
