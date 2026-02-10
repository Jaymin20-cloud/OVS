/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Testing Triggers
*/
-- Test INSERT operation
INSERT INTO Candidate (CandidateID, ElectionID, FirstName, LastName, PartyAffiliation, Biography)
VALUES (11, 4, 'Test', 'Candidate', 'Test Party', 'Test biography');

-- Test UPDATE operation
UPDATE Candidate
SET PartyAffiliation = 'Updated Party'
WHERE CandidateID = 11;

-- Test DELETE operation
DELETE FROM Candidate
WHERE CandidateID = 11;

-- View audit results
SELECT * FROM CandidateAudit;