# Assignment1: From ERD to SQL Tables
FitZone Fitness Center has decided to replace its spreadsheets with a relational database. The center 
wants to manage members, membership plans, trainers, fitness classes, rooms, and trainer certifications. You have been hired as the database designer.

# Table of Contents
- [ 1 - Task 1 — Conceptual ERD Design](#1)
- [ 2 - Task 2 — Relational Mapping](#2)
- [ 3 - Task 3 — SQL Table Creation](#3)


<div id='1'/>

## 1- Conceptual ERD Design

![ERD](ERDiagram.png)

<div id='2'/>

## 2- Relational Mapping

### 1. MemberShip Table
* **Primary Key:** `id`

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | INT | Auto-Increment, PK | Unique membership type ID |
| `Name` | VARCHAR(50) | NOT NULL | Name of the membership plan |
| `Duration` | INT | NOT NULL | Duration of the plan |
| `Fee` | DECIMAL(10,2) | NOT NULL | Cost of the membership |

---

### 2. Member Table
* **Primary Key:** `id`
* **Foreign Key:** `MS_ID` $\rightarrow$ `MemberShip(id)`

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | INT | Auto-Increment, PK | Unique member ID |
| `city` | VARCHAR(100) | NOT NULL | City of residence |
| `street` | VARCHAR(100) | | Street address |
| `birthoddate` | DATE | | Member's birth date |
| `FName` | VARCHAR(50) | NOT NULL | First name |
| `Lname` | VARCHAR(50) | NOT NULL | Last name |
| `phoneNumber` | VARCHAR(20) | | Contact phone number |
| `MS_ID` | INT | FK | Associated membership plan ID |

---


### 3. fitnessclass Table
* **Primary Key:** `id`
* **Foreign Key:** `traineerID` $\rightarrow$ `Trainer(id)`

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | INT | Auto-Increment, PK | Unique class ID |
| `trainerID` | INT | FK | Associated Trainer's ID |
| `className` | VARCHAR(100) | NOT NULL | Name of the fitness class |
| `MaxCapacity` | TINYINT | NOT NULL | Maximum allowed participants |
| `starttime` | TIME | NOT NULL | Scheduled start time |
| `classDate` | DATE | DEFAULT CURRENT_DATE |   | Date of the class |
| `diffuclty` | VARCHAR(50) | CHECK (...)  | ('Beginner', 'Intermediate', 'Advanced', 'All Levels') |

---

### 4. Memberclass Table (Junction Table)
* **Primary Keys (Composite PK):** `memberid`, `classid`
* **Foreign Keys:** 
  * `memberid` $\rightarrow$ `Member(id)`
  * `classid` $\rightarrow$ `fitnessclass(id)`

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `memberid` | INT | PK, FK | Member participating in the class |
| `classid` | INT | PK, FK | Class being attended |
| `registrationdate` | DATE | DEFAULT CURRENT_DATE | Date the member registered for the class |
| `sub_status` | VARCHAR(50) |CHECK (...) | ('Registered', 'Attended', 'Cancelled') |

---

### 5. Trainer Table
* **Primary Key:** `id`

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | INT | Auto-Increment, PK | Unique trainer ID |
| `Fname` | VARCHAR(50) | NOT NULL | First name |
| `LName` | VARCHAR(50) | NOT NULL | Last name |
| `hiredate` | DATE | NOT NULL | Date hired |
| `specialty` | VARCHAR(100) | NOT NULL | Area of expertise |
| `PhoneNumber` | VARCHAR(20) | | Contact phone number |

---

### 6. Certificate Table
* **Primary Key:** `code`

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `code` | VARCHAR(50) | PK | Unique certification code |
| `name` | VARCHAR(100) | NOT NULL | Certification name |
| `org` | VARCHAR(100) | NOT NULL | Issuing organization |

---

### 7. Traineer_Certificate Table (Junction Table)
* **Primary Keys (Composite PK):** `trainerid`, `certcode`
* **Foreign Keys:** 
  * `trainerid` $\rightarrow$ `Trainer(id)`
  * `certcode` $\rightarrow$ `Certificate(code)`

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `trainerid` | INT | PK, FK | Trainer who holds the certification |
| `certcode` | VARCHAR(50) | PK, FK | Certificate code |
| `earnedat` | DATE | NOT NULL | Date the certificate was earned |


<div id='3'/>

## 3- SQL Table Creation

```sql
-- 1. Create and use the database
CREATE DATABASE FitZone;
GO

USE FitZone;
GO

-- 2. Membership Table 
CREATE TABLE MemberShip (
    id INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Duration INT NOT NULL,
    Fee DECIMAL(10,2) NOT NULL
);
GO

-- 3. Trainer Table
CREATE TABLE Traineer (
    id INT IDENTITY(1,1) PRIMARY KEY,
    Fname VARCHAR(50) NOT NULL,
    LName VARCHAR(50) NOT NULL,
    hiredate DATE NOT NULL,
    specialty VARCHAR(100),
    phonenumber VARCHAR(20)
);
GO

-- 4. Certificate Table
CREATE TABLE certificate (
    code VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    org VARCHAR(100) NOT NULL
);
GO

-- 5. Trainer Certificate (Junction Table)
CREATE TABLE traineer_certifcate (
    trainerid INT,
    certcode VARCHAR(50),
    earnedat DATE NOT NULL,
    PRIMARY KEY (trainerid, certcode),
    CONSTRAINT FK_TrainerCert_Trainer FOREIGN KEY (trainerid) REFERENCES Traineer(id),
    CONSTRAINT FK_TrainerCert_Cert FOREIGN KEY (certcode) REFERENCES certificate(code)
);
GO

-- 6. Fitness Class Table 
CREATE TABLE fitnessclass (
    id INT IDENTITY(1,1) PRIMARY KEY,
    className VARCHAR(100) NOT NULL,
    MaxCapacity TINYINT NOT NULL,
    starttime TIME NOT NULL,
    classDate DATE NOT NULL,
    diffuclty VARCHAR(50),
    trainerid INT,
    CONSTRAINT CK_FitnessClass_Difficulty CHECK (diffuclty IN ('Beginner', 'Intermediate', 'Advanced', 'All Levels')),
    CONSTRAINT FK_FitnessClass_Trainer FOREIGN KEY (trainerid) REFERENCES Traineer(id)
);
GO

-- 7. Member Table
CREATE TABLE Member (
    id INT IDENTITY(1,1) PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    street VARCHAR(100),
    birthoddate DATE,
    FName VARCHAR(50) NOT NULL,
    Lname VARCHAR(50) NOT NULL,
    phoneNumber VARCHAR(20),
    MS_ID INT,
    CONSTRAINT FK_Member_MS FOREIGN KEY (MS_ID) REFERENCES MemberShip(id)
);
GO

-- 8. Member Class (Junction Table with CHECK constraint)
CREATE TABLE Memberclass (
    memberid INT,
    classid INT,
    registrationdate DATE DEFAULT GETDATE(),
    sub_status VARCHAR(50),
    PRIMARY KEY (memberid, classid),
    CONSTRAINT CK_Memberclass_SubStatus CHECK (sub_status IN ('Registered', 'Attended', 'Cancelled')),
    CONSTRAINT FK_Memberclass_Member FOREIGN KEY (memberid) REFERENCES Member(id),
    CONSTRAINT FK_Memberclass_Class FOREIGN KEY (classid) REFERENCES fitnessclass(id)
);
GO