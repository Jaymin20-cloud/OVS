/*
** Team 57
** Author: Mahi Sidda, Jaymin Shah
** ASU ID: 1231848958, 1232675446
** Course: IFT/530
** SQL Server Version: Microsoft SQL Server 2012 (SP1) 
** History
** Date Created    Comments
** 12/06/2024      Created Tables
*/
-- 1. Creating the Voter table
CREATE TABLE Voter (
    VoterID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL,
    DOB DATE NOT NULL,
    Address VARCHAR(255) NOT NULL,
    IsEligible BIT NOT NULL
);

-- 2. Creating the Election table
CREATE TABLE Election (
    ElectionID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    ElectionType VARCHAR(50) NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL
);

-- 3. Creating the Candidate table
CREATE TABLE Candidate (
    CandidateID INT PRIMARY KEY,
    ElectionID INT NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    PartyAffiliation VARCHAR(100) NOT NULL,
    Biography TEXT,
    FOREIGN KEY (ElectionID) REFERENCES Election(ElectionID)
);

-- 4. Creating the Vote table
CREATE TABLE Vote (
    VoteID INT PRIMARY KEY,
    ElectionID INT NOT NULL,
    CandidateID INT NOT NULL,
    VoterID INT NOT NULL,
    VoteTime DATETIME NOT NULL,
    FOREIGN KEY (ElectionID) REFERENCES Election(ElectionID),
    FOREIGN KEY (CandidateID) REFERENCES Candidate(CandidateID),
    FOREIGN KEY (VoterID) REFERENCES Voter(VoterID)
);

-- 5. Creating the Admin table
CREATE TABLE Admin (
    AdminID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL
);

-- 6. Creating the AuditLog table
CREATE TABLE AuditLog (
    LogID INT PRIMARY KEY,
    AdminID INT NOT NULL,
    Action VARCHAR(255) NOT NULL,
    ActionTime DATETIME NOT NULL,
    Details TEXT,
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);
