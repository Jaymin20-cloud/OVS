/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Testing Stored Procedure 
*/
-- Execute the stored procedure for the Presidential Election (ElectionID 1)
EXEC GetElectionResults @ElectionID = 1;

-- Execute the stored procedure for the Municipal Election (ElectionID 2)
EXEC GetElectionResults @ElectionID = 2;