CREATE DATABASE FOODBANK;

-- TABLE CREATION NO FKS

CREATE TABLE VOLUNTEER(
    VolunteerID             INT AUTO_INCREMENT NOT NULL,
    VolFName                VARCHAR(50) NOT NULL,
    VolLName                VARCHAR(50) NOT NULL,
    VolPhone                CHAR(10) NOT NULL,
    VolEmail                VARCHAR(100) NOT NULL,
    VolEmerContName         VARCHAR(100) NOT NULL,
    VolEmerContPhone        CHAR(10) NOT NULL,

    PRIMARY KEY(VolunteerID)
);

CREATE TABLE V_ROLE(
    RoleID                  INT AUTO_INCREMENT NOT NULL,
    RoleDesc                VARCHAR(100),

    PRIMARY KEY(RoleID)
);

CREATE TABLE CLIENT(
    ClientID                INT AUTO_INCREMENT NOT NULL,
    ClientFName             VARCHAR(50) NOT NULL,
    ClientLName             VARCHAR(50) NOT NULL,
    ClientDOB               DATE NOT NULL,
    ClientPhoneNum          CHAR(10),
    ClientAddUnit           VARCHAR(10),
    ClientAddStreet         VARCHAR(100) NOT NULL,
    ClientAddCity           VARCHAR(50) NOT NULL,
    ClientAddState          CHAR(2) NOT NULL,
    ClientAddZIP            CHAR(5) NOT NULL,
    ClientHouseholdSize     INT DEFAULT '1' NOT NULL CHECK (ClientHouseholdSize > 0 AND ClientHouseholdSize < 20), 
    ClientRegDate           DATE DEFAULT CURRENT_DATE(),

    PRIMARY KEY(ClientID)
);

CREATE TABLE DIS_EVENT(
    EventID                 INT AUTO_INCREMENT NOT NULL,
    EventName               VARCHAR(50) NOT NULL,
    EventLocUnit            VARCHAR(10),
    EventLocStreet          VARCHAR(100) NOT NULL,
    EventLocCity            VARCHAR(50) NOT NULL,
    EventLocState           CHAR(2) NOT NULL,
    EventLocZIP             CHAR(5) NOT NULL,
    EventDate               DATE NOT NULL,
    EventStartT             TIME NOT NULL,
    EventEndT               TIME NOT NULL,

    PRIMARY KEY(EventID)
);

CREATE TABLE PACKAGE_TYPE(
    PackageTypeID           INT AUTO_INCREMENT NOT NULL,
    PackageTypeName         VARCHAR(50) NOT NULL,
    PackageTypeDesc         VARCHAR(500),
    PackageIntendHouseSize  INT NOT NULL CHECK (PackageIntendHouseSize > 0),

    PRIMARY KEY(PackageTypeID)
);

CREATE TABLE ITEM(
    ItemID                  INT AUTO_INCREMENT NOT NULL,
    ItemName                VARCHAR(50) NOT NULL,
    ItemCategory            VARCHAR(50) NOT NULL,
    ItemUnitType            VARCHAR(50) NOT NULL,
    ItemQOH                 INT NOT NULL,

    PRIMARY KEY(ItemID)
);

CREATE TABLE DONOR(
    DonorID                 INT AUTO_INCREMENT NOT NULL,
    DonorName               VARCHAR(100) UNIQUE NOT NULL,
    DonorType               VARCHAR(20) NOT NULL,
    DonorContName           VARCHAR(100) NOT NULL,
    DonorContPhone          CHAR(10) NOT NULL,

    PRIMARY KEY(DonorID)
);

-- TABLE CREATION W FKS

CREATE TABLE SHIFT(
    ShiftID                 INT AUTO_INCREMENT NOT NULL,
    ShiftDate               DATE NOT NULL,
    ShiftTimeInMin          INT NOT NULL CHECK (ShiftTimeInMin > 0),
    RoleID                  INT NOT NULL,

    PRIMARY KEY(ShiftID),
    FOREIGN KEY(RoleID) REFERENCES V_ROLE(RoleID) ON DELETE RESTRICT
);

CREATE TABLE ASSIGNMENT(
    VolunteerID             INT NOT NULL,
    RoleID                  INT NOT NULL,

    PRIMARY KEY(VolunteerID, RoleID),
    FOREIGN KEY(VolunteerID) REFERENCES VOLUNTEER(VolunteerID) ON DELETE RESTRICT,
    FOREIGN KEY(RoleID) REFERENCES V_ROLE(RoleID) ON DELETE RESTRICT
);

CREATE TABLE ATTENDEE(
    AttendeeID              INT AUTO_INCREMENT NOT NULL,
    ClientID                INT NOT NULL,
    EventID                 INT NOT NULL,
    AttendeeCheckInT        TIME DEFAULT CURRENT_TIMESTAMP(),

    PRIMARY KEY(AttendeeID),
    FOREIGN KEY(ClientID) REFERENCES CLIENT(ClientID) ON DELETE RESTRICT,
    FOREIGN KEY(EventID) REFERENCES DIS_EVENT(EventID) ON DELETE RESTRICT
);

CREATE TABLE DISTRIBUTION(
    DistID                  INT AUTO_INCREMENT NOT NULL,
    DistDate                DATE NOT NULL,
    DistNotes               VARCHAR(500),
    EventID                 INT NOT NULL,
    ClientID                INT NOT NULL,
    DistCheckOutT           TIME DEFAULT CURRENT_TIMESTAMP(),
    
    PRIMARY KEY(DistID),
    FOREIGN KEY(EventID) REFERENCES DIS_EVENT(EventID) ON DELETE RESTRICT,
    FOREIGN KEY(ClientID) REFERENCES CLIENT(ClientID) ON DELETE RESTRICT
);

CREATE TABLE PACKAGE(
    PackageID               INT AUTO_INCREMENT NOT NULL,
    PackageAssemDate        DATE NOT NULL,
    PackageDesc             VARCHAR(500),
    PackageStatus           VARCHAR(20) NOT NULL,
    PackageTypeID           INT NOT NULL,
    DistID                  INT,

    PRIMARY KEY(PackageID),
    FOREIGN KEY(PackageTypeID) REFERENCES PACKAGE_TYPE(PackageTypeID) ON DELETE RESTRICT,
    FOREIGN KEY(DistID) REFERENCES DISTRIBUTION(DistID) ON DELETE RESTRICT
);

CREATE TABLE ITEM_REQUIRED(
    ItemReqID               INT AUTO_INCREMENT NOT NULL,
    ItemID                  INT NOT NULL,
    PackageTypeID           INT NOT NULL,
    ItemReqQty              INT NOT NULL CHECK (ItemReqQty > 0),
    
    PRIMARY KEY(ItemReqID),
    FOREIGN KEY(ItemID) REFERENCES ITEM(ItemID) ON DELETE RESTRICT,
    FOREIGN KEY(PackageTypeID) REFERENCES PACKAGE_TYPE(PackageTypeID) ON DELETE RESTRICT
);

CREATE TABLE ITEM_PACKAGED(
    ItemPackagedID          INT AUTO_INCREMENT NOT NULL,
    ItemID                  INT NOT NULL,
    PackageID               INT NOT NULL,
    ItemPackagedQty         INT NOT NULL CHECK (ItemPackagedQty > 0),
    
    PRIMARY KEY(ItemPackagedID),
    FOREIGN KEY(ItemID) REFERENCES ITEM(ItemID) ON DELETE RESTRICT,
    FOREIGN KEY(PackageID) REFERENCES PACKAGE(PackageID) ON DELETE RESTRICT
);

CREATE TABLE DONATION(
    DonationID               INT AUTO_INCREMENT NOT NULL,
    DonorID                  INT NOT NULL,
    DonationDate             DATE NOT NULL,
    DonationType             VARCHAR(100) NOT NULL,
    DonationStatus           VARCHAR(20) NOT NULL,
    
    PRIMARY KEY(DonationID),
    FOREIGN KEY(DonorID) REFERENCES DONOR(DonorID) ON DELETE RESTRICT
);

CREATE TABLE DONATION_ITEM(
    ItemID                   INT NOT NULL,
    DonationID               INT NOT NULL,
    DonationItemQty          INT NOT NULL CHECK (DonationItemQty > 0),
    DonationItemExpDate      DATE NOT NULL,
    
    PRIMARY KEY(ItemID, DonationID),
    FOREIGN KEY(ItemID) REFERENCES ITEM(ItemID) ON DELETE RESTRICT,
    FOREIGN KEY(DonationID) REFERENCES DONATION(DonationID) ON DELETE RESTRICT
);

-- INSERT STATEMENTS

INSERT INTO VOLUNTEER(VolFName, VolLName, VolPhone, VolEmail, VolEmerContName, VolEmerContPhone) VALUES
('Sam', 'Garner', '9712647263', 'sammy222@outlook.com', 'Tiffany Garner', '9716284632'),
('John', 'Doe', '1234567890', 'john.doe@gmail.com', 'Jane Doe', '0987654321'),
('Alice', 'Smith', '2345678901', 'alice.smith@hotmail.com', 'Bob Smith', '1098765432');

INSERT INTO V_ROLE(RoleDesc) VALUES
('Collect'),
('Sort'),
('Package'),
('Distribute');

INSERT INTO CLIENT(ClientFName, ClientLName, ClientDOB, ClientPhoneNum, ClientAddUnit, ClientAddStreet, ClientAddCity, ClientAddState, ClientAddZIP, ClientHouseholdSize, ClientRegDate) VALUES
('Michael', 'Johnson', '1985-03-15', '3456789012', 'Apt 1', '123 Main St', 'Polic', 'OK', '12345', 4, '2023-01-01'),
('Emily', 'Davis', '1990-07-22', '4567890123', NULL, '456 Oak Ave', 'Allen', 'TX', '67890', 1, '2023-01-01');

INSERT INTO DIS_EVENT(EventName, EventLocUnit, EventLocStreet, EventLocCity, EventLocState, EventLocZIP, EventDate, EventStartT, EventEndT) VALUES
('Food Drive', 'Suite 100', '789 Pine Rd', 'Polic', 'OK', '54321', '2026-02-15', '10:00:00', '14:00:00'),
('Community Meal', NULL, '123 Maple St', 'Allen', 'TX', '98765', '2026-03-10', '12:00:00', '16:00:00');

INSERT INTO ATTENDEE(ClientID, EventID, AttendeeCheckInT) VALUES
('1','1','11:15:00'),
('2','2','12:45:00');

INSERT INTO PACKAGE_TYPE(PackageTypeName, PackageTypeDesc, PackageIntendHouseSize) VALUES
('Single Adult Package', 'Package for a single adult household.', 1),
('Family of 4 Package', 'Package for a family of 4 household.', 4),
('Emergency Package', 'Package for emergency situations with essential items for 2 people.', 2);

INSERT INTO ITEM(ItemName, ItemCategory, ItemUnitType, ItemQOH) VALUES
('Canned Beans', 'Canned Goods', 'Cans', 100),
('Rice', 'Grains', 'Pounds', 200),
('Pasta', 'Grains', 'Pounds', 150),
('Cereal', 'Breakfast Foods', 'Boxes', 80),
('Peanut Butter', 'Spreads', 'Jars', 60);

INSERT INTO DONOR(DonorName, DonorType, DonorContName, DonorContPhone) VALUES
('Hyland Family Farms', 'Farm', 'Mc Donald', '9185672548'),
('CVS store#8901', 'Grocery Store', 'Anna McRay', '4189254761'),
('Sams sands', 'Business', 'Sam Jr', '6945327885'),
('Mr.TaxWriteOff', 'Individual', 'Mr.TaxWriteOff', '9999999999');

INSERT INTO SHIFT(ShiftDate, ShiftTimeInMin, RoleID) VALUES
('2026-12-18', '240', '1'),
('2026-12-19', '240', '2'),
('2026-12-20', '240', '3'),
('2026-12-21', '240', '4');

INSERT INTO ASSIGNMENT(VolunteerID, RoleID) VALUES
(1,1),
(1,2),
(2,4);

INSERT INTO DISTRIBUTION(DistDate, DistNotes, EventID, ClientID, DistCheckOutT) VALUES
('2026-02-15','Given a family of 4 package','1','1','12:45:00'),
('2026-03-10','Given a single adult package', '2', '2', '13:32:00');

INSERT INTO PACKAGE(PackageAssemDate, PackageDesc, PackageStatus, PackageTypeID, DistID) VALUES
('2026-01-25', 'Family of 4 package', 'Distributed', '2', '1'),
('2026-01-25', 'Family of 4 package', 'Ready', '2', NULL),
('2026-02-26', NULL, 'Assembling', '1', NULL);

INSERT INTO ITEM_REQUIRED(ItemID, ItemReqQty, PackageTypeID) VALUES
('2', '5', '1'),
('3', '2', '1'),
('5', '1', '1'),
('1', '3', '1'),
('1', '5', '2'),
('2', '10', '2'),
('3', '4', '2'),
('4', '2', '2'),
('5', '2', '2');

INSERT INTO ITEM_PACKAGED(ItemID, ItemPackagedQty, PackageID) VALUES
('1', '5', '1'),
('2', '10', '1'),
('3', '4', '1'),
('4', '2', '1'),
('5', '2', '1'),
('1', '5', '2'),
('2', '10', '2'),
('3', '4', '2'),
('4', '2', '2'),
('5', '2', '2');

INSERT INTO DONATION(DonorID, DonationDate, DonationType, DonationStatus) VALUES
('2', '2025-12-01', 'Canned Goods - Green Beans', 'Processed'),
('4', '2025-12-10', 'PB box of 20 jars', 'Processing');

INSERT INTO DONATION_ITEM(DonationID, ItemID, DonationItemQty, DonationItemExpDate) VALUES
('1', '1', '80', '2030-10-12'),
('2', '5', '20', '2030-12-01');
