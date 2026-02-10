/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Creating First Query and Converting it into View
*/
-- First View
CREATE VIEW ElectionResultsView AS
SELECT 
    e.Name AS ElectionName, 
    c.FirstName + ' ' + c.LastName AS CandidateName,
    c.PartyAffiliation,
    COUNT(v.VoteID) AS VoteCount
FROM 
    Election e
    JOIN Candidate c ON e.ElectionID = c.ElectionID
    LEFT JOIN Vote v ON c.CandidateID = v.CandidateID
WHERE 
    e.EndDate < GETDATE()
GROUP BY 
    e.Name, c.FirstName, c.LastName, c.PartyAffiliation;
