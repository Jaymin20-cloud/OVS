/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Creating Second Query and Converting it into View
*/
-- Second View
CREATE VIEW ActiveVotersView AS
SELECT 
    v.VoterID,
    v.FirstName,
    v.LastName,
    v.Email,
    COUNT(vt.VoteID) AS VotesCast
FROM 
    Voter v
    LEFT JOIN Vote vt ON v.VoterID = vt.VoterID
WHERE 
    v.IsEligible = 1
GROUP BY 
    v.VoterID, v.FirstName, v.LastName, v.Email
HAVING 
    COUNT(vt.VoteID) > 0;