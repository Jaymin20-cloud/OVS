/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Creating CandidateAudit Table
*/
-- Create CandidateAudit table
CREATE TABLE CandidateAudit (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    CandidateID INT,
    ElectionID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    PartyAffiliation VARCHAR(100),
    Biography TEXT,
    AuditAction VARCHAR(10),
    AuditTimestamp DATETIME
);