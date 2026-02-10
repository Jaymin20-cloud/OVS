/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Creating Third Query and Converting it into View
*/
-- Third View

CREATE VIEW UpcomingElectionsView AS
SELECT 
    e.ElectionID,
    e.Name AS ElectionName,
    e.ElectionType,
    e.StartDate,
    e.EndDate,
    COUNT(c.CandidateID) AS CandidateCount
FROM 
    Election e
    LEFT JOIN Candidate c ON e.ElectionID = c.ElectionID
WHERE 
    e.StartDate > '2024-01-01'  -- Use a date before the earliest election start date
GROUP BY 
    e.ElectionID, e.Name, e.ElectionType, e.StartDate, e.EndDate;