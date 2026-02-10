/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Creating DELETE Trigger
*/
-- Create DELETE trigger
CREATE TRIGGER tr_Candidate_Delete
ON Candidate
AFTER DELETE
AS
BEGIN
    INSERT INTO CandidateAudit (CandidateID, ElectionID, FirstName, LastName, PartyAffiliation, Biography, AuditAction, AuditTimestamp)
    SELECT d.CandidateID, d.ElectionID, d.FirstName, d.LastName, d.PartyAffiliation, d.Biography, 'DELETE', GETDATE()
    FROM deleted d;
END;
