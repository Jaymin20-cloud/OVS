/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Testing User Defined Function
*/
-- Test the function for multiple voters with a reference date of November 1, 2024
SELECT 
    VoterID,
    FirstName,
    LastName,
    DOB,
    dbo.GetVoterAge(VoterID, '2024-11-01') AS Age
FROM 
    Voter
WHERE 
    VoterID IN (1, 2, 3, 4, 5);