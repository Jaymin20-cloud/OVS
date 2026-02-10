/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Populating Tables
*/
-- Voter table (10 rows)
INSERT INTO Voter (VoterID, FirstName, LastName, Email, Password, DOB, Address, IsEligible)
VALUES 
(1, 'John', 'Doe', 'john.doe@example.com', 'password123', '1990-05-15', '123 Main St', 1),
(2, 'Jane', 'Smith', 'jane.smith@example.com', 'password456', '1985-08-22', '456 Elm St', 1),
(3, 'Alice', 'Johnson', 'alice.johnson@example.com', 'password789', '2000-12-30', '789 Oak St', 1),
(4, 'Bob', 'Brown', 'bob.brown@example.com', 'password101', '1992-07-10', '321 Pine St', 1),
(5, 'Charlie', 'Davis', 'charlie.davis@example.com', 'password102', '1988-03-25', '654 Maple St', 1),
(6, 'David', 'Miller', 'david.miller@example.com', 'password103', '1987-02-17', '432 Birch St', 1),
(7, 'Eva', 'Williams', 'eva.williams@example.com', 'password104', '1995-01-12', '678 Cedar St', 1),
(8, 'Frank', 'Jones', 'frank.jones@example.com', 'password105', '1989-09-21', '890 Pine St', 1),
(9, 'Grace', 'Taylor', 'grace.taylor@example.com', 'password106', '1991-11-03', '101 Oak St', 1),
(10, 'Henry', 'Anderson', 'henry.anderson@example.com', 'password107', '1984-07-15', '102 Maple St', 1);

-- Admin table (10 rows)
INSERT INTO Admin (AdminID, FirstName, LastName, Email, Password)
VALUES 
(1, 'System', 'Admin', 'admin@voting.com', 'adminpass123'),
(2, 'Alice', 'Cooper', 'alice.cooper@voting.com', 'adminpass124'),
(3, 'Bob', 'Stewart', 'bob.stewart@voting.com', 'adminpass125'),
(4, 'Charlie', 'Brown', 'charlie.brown@voting.com', 'adminpass126'),
(5, 'David', 'Clark', 'david.clark@voting.com', 'adminpass127'),
(6, 'Eva', 'Davis', 'eva.davis@voting.com', 'adminpass128'),
(7, 'Frank', 'White', 'frank.white@voting.com', 'adminpass129'),
(8, 'Grace', 'Garcia', 'grace.garcia@voting.com', 'adminpass130'),
(9, 'Hank', 'Nelson', 'hank.nelson@voting.com', 'adminpass131'),
(10, 'Ivy', 'Lopez', 'ivy.lopez@voting.com', 'adminpass132');

-- Election table (10 rows)
INSERT INTO Election (ElectionID, Name, ElectionType, StartDate, EndDate)
VALUES 
(1, '2024 Presidential Election', 'General', '2024-11-01', '2024-11-10'),
(2, '2024 Municipal Election', 'Local', '2024-11-01', '2024-11-05'),
(3, '2024 Mid-Term Election', 'General', '2024-09-01', '2024-09-15'),
(4, '2024 Senate Election', 'General', '2024-10-01', '2024-10-10'),
(5, '2024 Gubernatorial Election', 'Local', '2024-11-15', '2024-11-20'),
(6, '2024 City Council Election', 'Local', '2024-09-10', '2024-09-15'),
(7, '2024 School Board Election', 'Local', '2024-08-01', '2024-08-15'),
(8, '2024 National Election', 'General', '2024-11-01', '2024-11-10'),
(9, '2024 Judicial Election', 'General', '2024-08-15', '2024-08-30'),
(10, '2024 Agricultural Election', 'Special', '2024-09-01', '2024-09-10');

-- Candidate table (10 rows)
INSERT INTO Candidate (CandidateID, ElectionID, FirstName, LastName, PartyAffiliation, Biography)
VALUES 
(1, 1, 'John', 'Doe', 'Independent', 'Independent candidate for president.'),
(2, 1, 'Jane', 'Smith', 'Democratic', 'Democratic candidate for president.'),
(3, 1, 'Michael', 'Williams', 'Republican', 'Republican candidate for president.'),
(4, 1, 'Emily', 'Taylor', 'Libertarian', 'Libertarian candidate for president.'),
(5, 2, 'Alice', 'Johnson', 'Republican', 'Republican candidate for mayor.'),
(6, 2, 'Bob', 'Brown', 'Independent', 'Independent candidate for mayor.'),
(7, 2, 'Carol', 'Davis', 'Democratic', 'Democratic candidate for mayor.'),
(8, 3, 'David', 'Miller', 'Democratic', 'Democratic candidate for senate.'),
(9, 3, 'Eva', 'Williams', 'Independent', 'Independent candidate for senate.'),
(10, 3, 'Frank', 'Jones', 'Republican', 'Republican candidate for senate.');

-- Vote table (25 rows)
INSERT INTO Vote (VoteID, ElectionID, CandidateID, VoterID, VoteTime)
VALUES 
(1, 1, 1, 1, '2024-11-02 10:00:00'),
(2, 1, 2, 2, '2024-11-02 11:00:00'),
(3, 1, 3, 3, '2024-11-02 12:00:00'),
(4, 1, 4, 4, '2024-11-02 13:00:00'),
(5, 2, 5, 5, '2024-11-02 14:00:00'),
(6, 2, 6, 6, '2024-11-02 15:00:00'),
(7, 2, 7, 7, '2024-11-02 16:00:00'),
(8, 3, 8, 8, '2024-09-02 10:00:00'),
(9, 3, 9, 9, '2024-09-02 11:00:00'),
(10, 3, 10, 10, '2024-09-02 12:00:00'),
(11, 4, 1, 1, '2024-10-02 10:00:00'),
(12, 4, 2, 2, '2024-10-02 11:00:00'),
(13, 4, 3, 3, '2024-10-02 12:00:00'),
(14, 5, 4, 4, '2024-11-16 10:00:00'),
(15, 5, 5, 5, '2024-11-16 11:00:00'),
(16, 6, 6, 6, '2024-09-11 10:00:00'),
(17, 6, 7, 7, '2024-09-11 11:00:00'),
(18, 7, 8, 8, '2024-08-02 12:00:00'),
(19, 7, 9, 9, '2024-08-02 13:00:00'),
(20, 8, 10, 10, '2024-11-02 14:00:00'),
(21, 8, 1, 1, '2024-11-02 15:00:00'),
(22, 9, 2, 2, '2024-08-16 16:00:00'),
(23, 9, 3, 3, '2024-08-16 17:00:00'),
(24, 10, 4, 4, '2024-09-02 18:00:00'),
(25, 10, 5, 5, '2024-09-02 19:00:00');

-- AuditLog table (25 rows)
INSERT INTO AuditLog (LogID, AdminID, Action, ActionTime, Details)
VALUES 
(1, 1, 'Insert Candidate', '2024-10-15 09:00:00', 'Added John Doe as candidate for the presidential election.'),
(2, 1, 'Update Election', '2024-10-16 10:00:00', 'Updated the election end date for the presidential election.'),
(3, 2, 'Insert Election', '2024-10-17 11:00:00', 'Inserted a new city council election.'),
(4, 3, 'Delete Candidate', '2024-10-18 12:00:00', 'Deleted a candidate from the municipal election.'),
(5, 4, 'Update Candidate', '2024-10-19 13:00:00', 'Updated biography of a mayoral candidate.'),
(6, 5, 'Insert Candidate', '2024-10-20 14:00:00', 'Added new candidate for senate election.'),
(7, 6, 'Delete Election', '2024-10-21 15:00:00', 'Removed an election from the system.'),
(8, 7, 'Update Election', '2024-10-22 16:00:00', 'Modified the start date of the election.'),
(9, 8, 'Insert Election', '2024-10-23 17:00:00', 'Created a new presidential election.'),
(10, 9, 'Delete Candidate', '2024-10-24 18:00:00', 'Removed a candidate from the city council race.'),
(11, 10, 'Update Candidate', '2024-10-25 19:00:00', 'Modified the party affiliation of a candidate.'),
(12, 1, 'Insert Candidate', '2024-10-26 20:00:00', 'Added a new candidate for the senate election.'),
(13, 2, 'Update Election', '2024-10-27 21:00:00', 'Updated election dates for a national election.'),
(14, 3, 'Delete Candidate', '2024-10-28 22:00:00', 'Deleted a candidate from the senate election.'),
(15, 4, 'Insert Candidate', '2024-10-29 23:00:00', 'Added a new gubernatorial candidate.'),
(16, 5, 'Update Election', '2024-10-30 00:00:00', 'Extended the deadline for voter registration.'),
(17, 6, 'Insert Election', '2024-10-31 01:00:00', 'Added a new regional election.'),
(18, 7, 'Delete Candidate', '2024-11-01 02:00:00', 'Removed a candidate from the judicial election.'),
(19, 8, 'Update Candidate', '2024-11-02 03:00:00', 'Updated the profile of a mayoral candidate.'),
(20, 9, 'Insert Election', '2024-11-03 04:00:00', 'Inserted a new local election.'),
(21, 10, 'Update Election', '2024-11-04 05:00:00', 'Updated the voting schedule for the district election.'),
(22, 1, 'Delete Candidate', '2024-11-05 06:00:00', 'Deleted a candidate from the national election.'),
(23, 2, 'Insert Candidate', '2024-11-06 07:00:00', 'Added a candidate for the international election.'),
(24, 3, 'Update Election', '2024-11-07 08:00:00', 'Updated election start date for a finance election.'),
(25, 4, 'Insert Candidate', '2024-11-08 09:00:00', 'Added a new candidate for welfare election.');