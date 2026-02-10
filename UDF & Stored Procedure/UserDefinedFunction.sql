/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Creating User Defined Function create and drop script
*/
CREATE FUNCTION GetVoterAge
(
    @VoterID INT,
    @ReferenceDate DATE
)
RETURNS INT
AS
BEGIN
    DECLARE @Age INT;
    SELECT @Age = DATEDIFF(YEAR, DOB, @ReferenceDate) - 
                  CASE 
                      WHEN (MONTH(DOB) > MONTH(@ReferenceDate)) OR 
                           (MONTH(DOB) = MONTH(@ReferenceDate) AND DAY(DOB) > DAY(@ReferenceDate))
                      THEN 1
                      ELSE 0
                  END
    FROM Voter
    WHERE VoterID = @VoterID;
    
    RETURN @Age;
END

-- To drop the function
-- DROP FUNCTION GetVoterAge;

-- Example usage:
-- SELECT dbo.GetVoterAge(1, '2024-11-01') AS VoterAge;