/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Creating Stored Procedure create and drop script
*/
CREATE PROCEDURE GetElectionResults
    @ElectionID INT
AS
BEGIN
    SELECT 
        c.FirstName + ' ' + c.LastName AS CandidateName,
        c.PartyAffiliation,
        COUNT(v.VoteID) AS VoteCount
    FROM 
        Candidate c
        LEFT JOIN Vote v ON c.CandidateID = v.CandidateID
    WHERE 
        c.ElectionID = @ElectionID
    GROUP BY 
        c.FirstName, c.LastName, c.PartyAffiliation
    ORDER BY 
        VoteCount DESC;
END

-- To drop the stored procedure
-- DROP PROCEDURE GetElectionResults;

-- Example usage:
-- EXEC GetElectionResults @ElectionID = 1;