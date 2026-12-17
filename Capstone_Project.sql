CREATE DATABASE Agritech_Analysis;
USE Agritech_Analysis;

SELECT * FROM crop_production;
DESC crop_production;

SELECT * FROM clean_irrigation;
DESC clean_irrigation;

SELECT * FROM clean_faostat;
DESC clean_faostat;

SELECT * FROM clean_fertilizer;
DESC clean_fertilizer;

SELECT * FROM clean_precipitation;
DESC clean_precipitation;

SELECT * FROM clean_rainfall;
DESC clean_rainfall;

SHOW TABLES;

ALTER TABLE crop_production ADD COLUMN Crop_ID INT AUTO_INCREMENT PRIMARY KEY FIRST;
ALTER TABLE clean_irrigation ADD COLUMN State_ID INT AUTO_INCREMENT PRIMARY KEY FIRST;
ALTER TABLE clean_faostat ADD COLUMN Record_ID INT AUTO_INCREMENT PRIMARY KEY FIRST;
ALTER TABLE clean_rainfall ADD COLUMN Rainfall_ID INT AUTO_INCREMENT PRIMARY KEY FIRST;
ALTER TABLE clean_precipitation ADD COLUMN Precipitation_ID INT AUTO_INCREMENT PRIMARY KEY FIRST;

ALTER TABLE crop_production MODIFY Crop TEXT NOT NULL;
ALTER TABLE crop_production MODIFY Season TEXT NOT NULL;
ALTER TABLE clean_irrigation MODIFY `State/UT` TEXT NOT NULL;

ALTER TABLE crop_production ADD CONSTRAINT chk_production CHECK (`Production-2024-25`>=0);
ALTER TABLE crop_production ADD CONSTRAINT chk_yield CHECK (`Yield-2024-25`>=0);
ALTER TABLE clean_irrigation ADD CONSTRAINT chk_balance CHECK (`Balance projects`>=0);

ALTER TABLE clean_irrigation ALTER `Balance projects` SET DEFAULT 0;

SELECT * FROM crop_production WHERE crop IS NULL;
SHOW COLUMNS FROM crop_production;

SELECT Crop, ROUND(AVG(
(`Yield-2020-21`+
 `Yield-2021-22`+
 `Yield-2022-23`+
 `Yield-2023-24`+
 `Yield-2024-25`) / 5
 ), 2) AS Average_Yield FROM crop_production GROUP BY Crop
 ORDER BY Average_Yield DESC;
 
 # INTERPRETATION:
 
 # This analysis identifies crops that have maintained strong production and yield over multiple years. Consistently high-performing crops 
 indicate stable agricultural performance and can be prioritized for future cultivation, investment, and food security planning.
 
SELECT
R.year,
P.`Annual precipitation`,
R.`Rice | 00000027 || Yield | 005412 || tonnes per hectare`,
R.`Wheat | 00000015 || Yield | 005412 || tonnes per hectare`
FROM clean_rainfall R
INNER JOIN clean_precipitation P
ON R.year=P.year
ORDER BY R.year;

# INTERPRETATION:

# This analysis compares agricultural performance across different years with rainfall patterns. Years with favorable rainfall generally 
support better crop productivity, helping stakeholders understand the importance of rainfall in agricultural planning and resource management.

SELECT Crop,ROUND(
(
`Yield-2024-25` - `Yield-2020-21`
),2)
AS Yield_Growth,
RANK() OVER(
ORDER BY
(`Yield-2024-25` - `Yield-2020-21`) DESC
)
AS Ranking
FROM crop_production;

# INTERPRETATION:

# This analysis highlights crops that have demonstrated continuous improvement in productivity over the years. These crops reflect positive
 agricultural development and may benefit from improved farming practices, better resource management, or technological advancements.

CREATE VIEW view_crop_performance AS
SELECT Crop, ROUND((
`Yield-2020-21`+
`Yield-2021-22`+
`Yield-2022-23`+
`Yield-2023-24`+
`Yield-2024-25`)/5,2) AS AvgYield FROM crop_production;

SELECT * FROM view_crop_performance WHERE AvgYield>
(
SELECT AVG(AvgYield) FROM view_crop_performance
);

# INTERPRETATION:

# This analysis identifies crops with strong historical performance in terms of production and productivity. Prioritizing these crops can 
support better agricultural planning, improve resource utilization, and contribute to sustainable agricultural growth.

SELECT `State/UT`, `Balance projects`,
CASE
WHEN `Balance projects`>=20
THEN 'High Priority'
WHEN `Balance projects`>=10
THEN 'Medium Priority'
ELSE 'Low Priority'
END AS Priority
FROM clean_irrigation
ORDER BY `Balance projects` DESC;

CALL PriorityStates();

# INTERPRETATION:

# This analysis identifies states with a higher number of pending or incomplete irrigation projects. These states may require additional 
investment and infrastructure development to improve water availability, strengthen agricultural productivity, and enhance long-term farming 
sustainability.

CREATE TABLE irrigation_log(
LogID INT AUTO_INCREMENT PRIMARY KEY,
StateName VARCHAR(100),
OldBalance INT,
NewBalance INT,
UpdatedOn TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER trg_irrigation
AFTER UPDATE
ON clean_irrigation
FOR EACH ROW
BEGIN
INSERT INTO irrigation_log
(StateName,OldBalance,NewBalance)
VALUES
(
OLD.`State/UT`,
OLD.`Balance projects`,
NEW.`Balance projects`
);
END//
DELIMITER ;

SHOW TRIGGERS;

SET SQL_SAFE_UPDATES = 0;

START TRANSACTION;
UPDATE clean_irrigation
SET `Balance projects`=`Balance projects`-2
WHERE `State/UT`='Telangana';
ROLLBACK;
COMMIT;

# INTERPRETATION:

# This analysis demonstrates how organized agricultural data can support efficient monitoring, reporting, and decision-making. Well-managed 
information enables stakeholders to access reliable insights, track agricultural performance, and make timely decisions for effective planning 
and resource management.

# OVERALL INTERPRETATION:

# The analysis examines the relationship between crop production, rainfall, and irrigation to evaluate agricultural performance over time. 
By identifying high-performing crops, favorable rainfall conditions, productivity improvements, and irrigation needs, the findings help 
stakeholders make informed decisions for sustainable farming, efficient resource allocation, and long-term agricultural planning.