CREATE DATABASE FoodBank;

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
    ClientDOB               DATE DEFAULT('9999-99-99') NOT NULL,
    ClientPhoneNum          CHAR(10),
    ClientAddUnit           VARCHAR(10),
    ClientAddStreet         VARCHAR(100) ,
    ClientAddCity           VARCHAR(50) NOT NULL,
    ClientAddState          CHAR(2) NOT NULL,
    ClientAddZIP            CHAR(5) NOT NULL,
    ClientHouseholdSize     INT DEFAULT(1) NOT NULL CHECK (ClientHouseholdSize > 0 AND ClientHouseholdSize < 20), 
    ClientRegDate           DATE DEFAULT(CURRENT_DATE),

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
    PackageName             VARCHAR(50) NOT NULL,
    PackageDesc             VARCHAR(500),
    PackageIntendHouseSize  INT NOT NULL CHECK(PackageIntendHouseSize > 0),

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
    ShiftHours              INT NOT NULL CHECK(ShiftHours > 0),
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
    AttendeeCheckInT        TIME DEFAULT(CURRENT_TIMESTAMP),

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
    DistCheckOutT           TIME DEFAULT(CURRENT_TIMESTAMP),
    DistNumHousesServed     INT NOT NULL CHECK(DistNumHousesServed > 0),
    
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
    
    PRIMARY KEY(PackageID),
    FOREIGN KEY(PackageTypeID) REFERENCES PACKAGE_TYPE(PackageTypeID) ON DELETE RESTRICT
);

CREATE TABLE ITEM_REQUIRED(
    ItemReqID               INT AUTO_INCREMENT NOT NULL,
    ItemID                  INT NOT NULL,
    PackageTypeID           INT NOT NULL,
    ItemReqQty              INT NOT NULL CHECK(ItemReqQty > 0),
    
    PRIMARY KEY(ItemReqID),
    FOREIGN KEY(ItemID) REFERENCES ITEM(ItemID) ON DELETE RESTRICT,
    FOREIGN KEY(PackageTypeID) REFERENCES PACKAGE_TYPE(PackageTypeID) ON DELETE RESTRICT
);

CREATE TABLE ITEM_PACKAGED(
    ItemPackagedID          INT AUTO_INCREMENT NOT NULL,
    ItemID                  INT NOT NULL,
    PackageID               INT NOT NULL,
    ItemPackagedQty         INT NOT NULL CHECK(ItemPackagedQty > 0),
    
    PRIMARY KEY(ItemPackagedID),
    FOREIGN KEY(ItemID) REFERENCES ITEM(ItemID) ON DELETE RESTRICT,
    FOREIGN KEY(PackageID) REFERENCES PACKAGE(PackageID) ON DELETE RESTRICT
);

CREATE TABLE DONATION(
    DonationID               INT AUTO_INCREMENT NOT NULL,
    DonorID                  INT NOT NULL,
    DonationDate             DATE NOT NULL,
    DonationType             VARCHAR(20) NOT NULL,
    DonationStatus           VARCHAR(20) NOT NULL,
    
    PRIMARY KEY(DonationID),
    FOREIGN KEY(DonorID) REFERENCES DONOR(DonorID) ON DELETE RESTRICT
);

CREATE TABLE DONATION_ITEM(
    ItemID                   INT NOT NULL,
    DonationID               INT NOT NULL,
    DonationItemQty          INT NOT NULL CHECK(DonationItemQty > 0),
    DonationItemExpDate      DATE NOT NULL,
    
    PRIMARY KEY(ItemID, DonationID),
    FOREIGN KEY(ItemID) REFERENCES ITEM(ItemID) ON DELETE RESTRICT,
    FOREIGN KEY(DonationID) REFERENCES DONATION(DonationID) ON DELETE RESTRICT
);

-- INSERT STATEMENTS

