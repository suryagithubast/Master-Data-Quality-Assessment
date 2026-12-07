/* MASTER DATA QUALITY ASSESSMENT - RUN AFTER LOADING dbo.MasterData */
-- 1. Record counts
SELECT DataObject, COUNT(*) AS TotalRecords FROM dbo.MasterData GROUP BY DataObject ORDER BY DataObject;

-- 2. Completeness
SELECT DataObject, COUNT(*) AS TotalRecords,
 SUM(CASE WHEN NULLIF(LTRIM(RTRIM(CustomerName)),'') IS NULL THEN 1 ELSE 0 END) AS MissingName,
 SUM(CASE WHEN NULLIF(LTRIM(RTRIM(Email)),'') IS NULL THEN 1 ELSE 0 END) AS MissingEmail,
 SUM(CASE WHEN NULLIF(LTRIM(RTRIM(TaxReference)),'') IS NULL THEN 1 ELSE 0 END) AS MissingTaxReference,
 SUM(CASE WHEN NULLIF(LTRIM(RTRIM(CustomerName)),'') IS NOT NULL AND NULLIF(LTRIM(RTRIM(Email)),'') IS NOT NULL AND NULLIF(LTRIM(RTRIM(TaxReference)),'') IS NOT NULL THEN 1 ELSE 0 END) AS CompleteRecords
FROM dbo.MasterData GROUP BY DataObject;

-- 3. Conformity
SELECT DataObject,RecordID,Email,'Invalid email' AS Issue FROM dbo.MasterData WHERE Email IS NOT NULL AND Email NOT LIKE '%_@_%._%';
SELECT DataObject,RecordID,Phone,'Invalid phone' AS Issue FROM dbo.MasterData WHERE Phone IS NOT NULL AND Phone LIKE '%[^0-9+ -]%';
SELECT DataObject,RecordID,CreatedDate,'Invalid date' AS Issue FROM dbo.MasterData WHERE TRY_CONVERT(date,CreatedDate,23) IS NULL;

-- 4. Validity
SELECT DataObject,RecordID,Country,'Unapproved country' AS Issue FROM dbo.MasterData WHERE Country NOT IN ('India','Germany','Singapore','United States','United Kingdom');
SELECT DataObject,RecordID,Status,'Unapproved status' AS Issue FROM dbo.MasterData WHERE Status NOT IN ('Active','Inactive','Pending');

-- 5. Duplicate email check
SELECT DataObject,LOWER(Email) AS NormalizedEmail,COUNT(*) AS DuplicateCount
FROM dbo.MasterData WHERE NULLIF(LTRIM(RTRIM(Email)),'') IS NOT NULL
GROUP BY DataObject,LOWER(Email) HAVING COUNT(*)>1;

-- 6. Synthetic consistency-style exception. TX99 is NOT a real tax rule.
SELECT DataObject,RecordID,Country,TaxReference FROM dbo.MasterData WHERE TaxReference LIKE 'TX99%';

-- 7. Consolidated scorecard
WITH Flags AS (
 SELECT *,
 CASE WHEN NULLIF(LTRIM(RTRIM(CustomerName)),'') IS NOT NULL AND NULLIF(LTRIM(RTRIM(Email)),'') IS NOT NULL AND NULLIF(LTRIM(RTRIM(TaxReference)),'') IS NOT NULL THEN 1 ELSE 0 END AS CompletenessPass,
 CASE WHEN (Email IS NULL OR Email LIKE '%_@_%._%') AND (Phone IS NULL OR Phone NOT LIKE '%[^0-9+ -]%') AND TRY_CONVERT(date,CreatedDate,23) IS NOT NULL THEN 1 ELSE 0 END AS ConformityPass,
 CASE WHEN Country IN ('India','Germany','Singapore','United States','United Kingdom') AND Status IN ('Active','Inactive','Pending') THEN 1 ELSE 0 END AS ValidityPass,
 CASE WHEN TaxReference IS NOT NULL AND TaxReference NOT LIKE 'TX99%' THEN 1 ELSE 0 END AS ConsistencyPass
 FROM dbo.MasterData
)
SELECT DataObject,COUNT(*) AS TotalRecords,
 CAST(AVG(CAST(CompletenessPass AS decimal(10,4)))*100 AS decimal(5,2)) AS CompletenessScore,
 CAST(AVG(CAST(ConformityPass AS decimal(10,4)))*100 AS decimal(5,2)) AS ConformityScore,
 CAST(AVG(CAST(ValidityPass AS decimal(10,4)))*100 AS decimal(5,2)) AS ValidityScore,
 CAST(AVG(CAST(ConsistencyPass AS decimal(10,4)))*100 AS decimal(5,2)) AS ConsistencyScore,
 CAST(AVG((CompletenessPass+ConformityPass+ValidityPass+ConsistencyPass)/4.0)*100 AS decimal(5,2)) AS OverallQualityScore
FROM Flags GROUP BY DataObject ORDER BY DataObject;
