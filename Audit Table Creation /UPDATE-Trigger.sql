/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Creating UPDATE Trigger
*/
-- Create UPDATE trigger
CREATE TRIGGER tr_Candidate_Update
ON Candidate
AFTER UPDATE
AS
BEGIN
    INSERT INTO CandidateAudit (CandidateID, ElectionID, FirstName, LastName, PartyAffiliation, Biography, AuditAction, AuditTimestamp)
    SELECT i.CandidateID, i.ElectionID, i.FirstName, i.LastName, i.PartyAffiliation, i.Biography, 'UPDATE', GETDATE()
    FROM inserted i;
END;