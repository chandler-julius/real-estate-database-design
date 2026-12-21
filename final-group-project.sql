CREATE database RealEstateDB;
USE RealEstateDB;
Create Table Buyers (
BuyerID INT Primary Key,
BuyerFName VARCHAR(50),
BuyerLName VARCHAR(50),
BuyerAddress VARCHAR(50),
BuyerCity VARCHAR(50),
BuyerState VARCHAR(2),
BuyerZip VARCHAR(10),
BuyerPhone VARCHAR(15),
BuyerEmail VARCHAR(75),
BuyerOccupation VARCHAR(50),
BuyerSalary Decimal(10,2),
BuyerCredit int
);
Create Table SalesAgent (
AgentID INT Primary Key,
AgentFName VARCHAR(50),
AgentLName VARCHAR(50),
AgentAddress VARCHAR(50),
AgentCity VARCHAR(50),
AgentState VARCHAR(2),
AgentZip VARCHAR(10),
AgentPhone VARCHAR(15)
);
Create Table Property (
ParcelNumber VARCHAR(20) Primary Key,
PropAddress VARCHAR(50),
PropCity VARCHAR(50),
PropState VARCHAR(2),
PropZip VARCHAR(10),
Bedrooms INT,
Bathrooms Decimal(3,1),
SquareFt INT,
PurchaseDate DATE,
PurchaseCost DECIMAL(12,2),
MarketValue DECIMAL(12,2),
Description VARCHAR(100),
AgentID INT,
Foreign Key (AgentID) References SalesAgent(AgentID)
);
Create Table PropertyBuyer (
ParcelNumber VARCHAR(20),
BuyerID INT,
PurchaseAmount DECIMAL(12,2),
PurchaseDate DATE,
Primary Key (ParcelNumber, BuyerID),
Foreign Key (ParcelNumber) References Property(ParcelNumber),
Foreign Key (BuyerID) References Buyers(BuyerID)
);
Create Table Employer (
EmployerID INT Primary Key,
EmployerName VARCHAR(50),
EmployerAddress VARCHAR(50),
EmployerCity VARCHAR(50),
EmployerState VARCHAR(2),
EmployerZip VARCHAR(10),
EmployerPhone VARCHAR(15)
);
Create Table Contractor (
ContractorID INT Primary Key,
ContractorName VARCHAR(50),
ContractorAddress VARCHAR(50),
ContractorCity VARCHAR(50),
ContractorState VARCHAR(2),
ContractorZip VARCHAR(10),
ContractorPhone VARCHAR(15)
);
Create Table Agreement (
AgreementID INT Primary Key,
ContractorID INT,
Foreign Key (ContractorID) References Contractor(ContractorID),
AgreementDescription VARCHAR(100)
);
Create Table Architecture (
StyleID INT Primary Key,
StyleName VARCHAR(50),
StyleDescription VARCHAR(100)
);
