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
    ClientAddStreet         VARCHAR(100) CHECK (ClientAddStreet is NOT NULL if ClientAddCity is NOT NULL),
    ClientAddCity           VARCHAR(50) CHECK (ClientAddCity is NOT NULL if ClientAddStreet is NOT NULL),
    ClientAddState          CHAR(2) CHECK (ClientAddState is NOT NULL if ClientAddStreet is NOT NULL),
    ClientAddZIP            CHAR(5) CHECK (ClientAddZIP is NOT NULL if ClientAddStreet is NOT NULL),,
    ClientHouseholdSize     INT DEFAULT(1) NOT NULL CHECK (ClientHouseholdSize > 0 AND < 20), 
    ClientRegDate           DATE DEFAULT(CURRENT_DATE),

    PRIMARY KEY(ClientID)
);

CREATE TABLE DIS_EVENT(
    EventID         INT AUTO_INCREMENT NOT NULL,
    EventName       VARCHAR(50) NOT NULL,
    EventLocUnit    VARCHAR(10),
    EventLocStreet  VARCHAR(100) NOT NULL,
    EventLocCity    VARCHAR(50) NOT NULL,
    EventLocState   CHAR(2) NOT NULL,
    EventLocZIP     CHAR(5) NOT NULL,
    EventDate       DATE NOT NULL,
    EventStartT     TIME NOT NULL,
    EventEndT       TIME NOT NULL,

    PRIMARY KEY(EventID)
);

CREATE TABLE PACKAGE_TYPE(
    PackageTypeID           INT AUTO_INCREMENT NOT NULL,
    PackageName             VARCHAR(50) NOT NULL,
    PackageDesc             VARCHAR(500),
    PackageIntendHouseSize INT NOT NULL CHECK(PackageIntendHouseSize > 0),

    PRIMARY KEY(PackageTypeID)
);

CREATE TABLE ITEM(
    ItemID          INT AUTO_INCREMENT NOT NULL,
    ItemName        VARCHAR(50) NOT NULL,
    ItemCategory    VARCHAR(50) NOT NULL,
    ItemUnitType    VARCHAR(50) NOT NULL,
    ItemQOH         INT NOT NULL,

    PRIMARY KEY(ItemID)
);

CREATE TABLE DONOR(
    DonorID         INT AUTO_INCREMENT NOT NULL,
    DonorName       VARCHAR(100) UNIQUE NOT NULL,
    DonorType       VARCHAR(20) NOT NULL,
    DonorContName   VARCHAR(100) NOT NULL,
    DonorContPhone  CHAR(10) NOT NULL,

    PRIMARY KEY(DonorID)
);

-- TABLE CREATION W FKS
CREATE TABLE SHIFT(
    ShiftID     INT AUTO_INCREMENT NOT NULL,
    ShiftDate   DATE NOT NULL,
    ShiftHours  INT NOT NULL CHECK(ShiftHours > 0)
    RoleID      INT NOT NULL,
    PRIMARY KEY(ShiftID),
    FOREIGN KEY(RoleID) REFERENCES V_ROLE(RoleID) ON DELETE RESTRICT
);

CREATE TABLE ASSIGNMENT(
    FOREIGN KEY(VolunteerID) REFERENCES VOLUNTEER(VolunteerID) ON DELETE RESTRICT,
    FOREIGN KEY(RoleID) REFERENCES V_ROLE(RoleID) ON DELETE RESTRICT
);

CREATE TABLE ATTENDEE(
    AttendeeID INT AUTO_INCREMENT NOT NULL,
    ClientID            INT NOT NULL,
    EventID             INT NOT NULL,
    AttendeeCheckInT    TIME DEFAULT(CURRENT_TIMESTAMP),

    PRIMARY KEY(AttendeeID),
    FOREIGN KEY(ClientID) REFERENCES CLIENT(ClientID) ON DELETE RESTRICT,
    FOREIGN KEY(EventID) REFERENCES DIS_EVENT(EventID) ON DELETE RESTRICT
);

CREATE TABLE DISTRIBUTION(

);

CREATE TABLE PACKAGE();

CREATE TABLE ITEM_REQUIRED();

CREATE TABLE ITEM_PACKAGED();

CREATE TABLE DONATION();

CREATE TABLE DONATION_ITEM();