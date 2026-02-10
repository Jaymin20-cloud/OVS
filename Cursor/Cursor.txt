/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Creating a Cursor and Included Script to drop
*/
-- Declare variables
DECLARE @CandidateID INT, @FirstName VARCHAR(50), @LastName VARCHAR(50), @PartyAffiliation VARCHAR(100)
DECLARE @NewBiography VARCHAR(MAX)

-- Create the cursor
DECLARE candidate_cursor CURSOR FOR
SELECT CandidateID, FirstName, LastName, PartyAffiliation
FROM Candidate
WHERE ElectionID = 1

-- Open the cursor
OPEN candidate_cursor

-- Fetch the first row
FETCH NEXT FROM candidate_cursor INTO @CandidateID, @FirstName, @LastName, @PartyAffiliation

-- Start the loop
WHILE @@FETCH_STATUS = 0
BEGIN
    -- Create a new biography
    SET @NewBiography = @FirstName + ' ' + @LastName + ' is a ' + @PartyAffiliation + ' candidate for the 2024 Presidential Election.'
    
    -- Update the candidate's biography
    UPDATE Candidate
    SET Biography = @NewBiography
    WHERE CandidateID = @CandidateID

    -- Fetch the next row
    FETCH NEXT FROM candidate_cursor INTO @CandidateID, @FirstName, @LastName, @PartyAffiliation
END

-- Close and deallocate the cursor
CLOSE candidate_cursor
DEALLOCATE candidate_cursor

-- Script To Drop
-- To drop the cursor (if needed)
-- DEALLOCATE candidate_cursor