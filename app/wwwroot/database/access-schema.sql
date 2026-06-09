-- AUKCOMPUTING initial SQL Server schema.
-- Generated from: auksales-orig_new - Copy_be.accdb
-- This is the first migration baseline. Relationships and data cleanup should be reviewed before production import.

CREATE TABLE dbo.tblCategory (
    CategoryID INT NOT NULL PRIMARY KEY,
    CategoryName NVARCHAR(50) NULL
);

CREATE TABLE dbo.tbSubcategory (
    SubcategoryID INT NOT NULL PRIMARY KEY,
    SubcategoryName NVARCHAR(255) NULL,
    CategoryID INT NULL,
    CONSTRAINT FK_tbSubcategory_tblCategory FOREIGN KEY (CategoryID) REFERENCES dbo.tblCategory(CategoryID)
);

CREATE TABLE dbo.tblProduct (
    PID INT NOT NULL PRIMARY KEY,
    ProductID NVARCHAR(255) NOT NULL,
    ProductName NVARCHAR(255) NULL,
    SubcategoryID INT NULL,
    Description NVARCHAR(255) NULL,
    CostPrice FLOAT NULL,
    SellingPrice FLOAT NULL,
    Discount FLOAT NULL,
    VAT DECIMAL(18, 4) NULL,
    OpeningStock DECIMAL(18, 4) NULL,
    Pic NVARCHAR(255) NULL,
    CONSTRAINT FK_tblProduct_tbSubcategory FOREIGN KEY (SubcategoryID) REFERENCES dbo.tbSubcategory(SubcategoryID)
);

CREATE TABLE dbo.tblCustomer (
    CID INT NOT NULL PRIMARY KEY,
    CustomerID NVARCHAR(255) NOT NULL,
    CustomerName NVARCHAR(MAX) NULL,
    Gender NVARCHAR(1) NULL,
    BirthDate DATETIME2 NULL,
    ContactNo NVARCHAR(255) NULL,
    City NVARCHAR(100) NULL,
    Addres NVARCHAR(255) NULL,
    Country NVARCHAR(50) NULL,
    RegisterDate DATETIME2 NULL,
    Email NVARCHAR(255) NULL,
    Pic NVARCHAR(255) NULL
);

CREATE TABLE dbo.tbSupplier (
    SubID INT NOT NULL PRIMARY KEY,
    SupplierID NVARCHAR(255) NULL,
    SubName NVARCHAR(30) NULL,
    SubAddress NVARCHAR(255) NULL,
    SubPhone NVARCHAR(30) NULL,
    OrgOrCo NVARCHAR(100) NULL,
    City NVARCHAR(255) NULL,
    Email NVARCHAR(255) NULL
);

CREATE TABLE dbo.tblSalesMan (
    SID INT NOT NULL PRIMARY KEY,
    SalesmanID NVARCHAR(255) NOT NULL,
    SalesManName NVARCHAR(30) NULL,
    Gender NVARCHAR(1) NULL,
    BirthDate DATETIME2 NULL,
    ContactNo NVARCHAR(255) NULL,
    City NVARCHAR(100) NULL,
    Addres NVARCHAR(255) NULL,
    Country NVARCHAR(50) NULL,
    RegisterDate DATETIME2 NULL,
    Email NVARCHAR(255) NULL,
    Pic NVARCHAR(255) NULL,
    Commission DECIMAL(18, 4) NULL
);

CREATE TABLE dbo.tblInvoice (
    InvoiceID INT NOT NULL PRIMARY KEY,
    InvoiceNo NVARCHAR(255) NULL,
    InvoiceDate DATETIME2 NULL,
    CustomerID INT NULL,
    SalesManID INT NULL,
    GrandTotal FLOAT NULL,
    TotalPaid FLOAT NULL,
    Balance FLOAT NULL,
    Remarks NVARCHAR(255) NULL,
    PurchaseNo NVARCHAR(255) NULL,
    Vendor NVARCHAR(255) NULL,
    InvDate DATETIME2 NULL,
    Description NVARCHAR(MAX) NULL,
    Invoice1 NVARCHAR(255) NULL,
    Invoice2 NVARCHAR(255) NULL,
    Invoice3 NVARCHAR(255) NULL,
    Invoice1T NVARCHAR(255) NULL,
    Invoice2T NVARCHAR(255) NULL,
    Invoice3T NVARCHAR(255) NULL,
    AukMd NVARCHAR(255) NULL,
    invno NVARCHAR(255) NULL,
    WO1 NVARCHAR(255) NULL,
    WO2 NVARCHAR(255) NULL,
    WOTotal NVARCHAR(255) NULL,
    Status NVARCHAR(255) NULL,
    CompletedOn DATETIME2 NULL,
    CONSTRAINT FK_tblInvoice_tblCustomer FOREIGN KEY (CustomerID) REFERENCES dbo.tblCustomer(CID),
    CONSTRAINT FK_tblInvoice_tblSalesMan FOREIGN KEY (SalesManID) REFERENCES dbo.tblSalesMan(SID)
);

CREATE TABLE dbo.InvoiceJoin (
    JoinID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    InvoiceID INT NULL,
    ProductID INT NULL,
    CostPrice DECIMAL(18, 4) NULL,
    SellingPrice DECIMAL(18, 4) NULL,
    Margin INT NULL,
    Qty INT NULL,
    Amount INT NULL,
    DiscountPer DECIMAL(18, 4) NULL,
    DiscountAmt DECIMAL(18, 4) NULL,
    VATPer DECIMAL(18, 4) NULL,
    VATAmt DECIMAL(18, 4) NULL,
    TotalAmount DECIMAL(18, 4) NULL,
    PurchaseNo NVARCHAR(255) NULL,
    InvDate NVARCHAR(255) NULL,
    ProductName NVARCHAR(255) NULL,
    Vendor NVARCHAR(255) NULL,
    QtyStock NVARCHAR(255) NULL,
    CONSTRAINT FK_InvoiceJoin_tblInvoice FOREIGN KEY (InvoiceID) REFERENCES dbo.tblInvoice(InvoiceID),
    CONSTRAINT FK_InvoiceJoin_tblProduct FOREIGN KEY (ProductID) REFERENCES dbo.tblProduct(PID)
);

CREATE TABLE dbo.tblPurchase (
    PurchaseID INT NOT NULL PRIMARY KEY,
    PurchaseNo NVARCHAR(255) NOT NULL,
    PurchaseDate DATETIME2 NULL,
    PurchaseType NVARCHAR(255) NULL,
    SupplierID INT NULL,
    SubTotal FLOAT NULL,
    DiscountPer INT NULL,
    DiscountAmt FLOAT NULL,
    PreviousDue FLOAT NULL,
    FreightCharges FLOAT NULL,
    OtherCharges FLOAT NULL,
    GrandTotal FLOAT NULL,
    TotalPayment FLOAT NULL,
    PaymentDue FLOAT NULL,
    Remarks NVARCHAR(255) NULL,
    ProductName NVARCHAR(255) NULL,
    InvNo NVARCHAR(255) NULL,
    InvDate DATETIME2 NULL,
    Payment NVARCHAR(255) NULL,
    PaymentDate NVARCHAR(255) NULL,
    CONSTRAINT FK_tblPurchase_tbSupplier FOREIGN KEY (SupplierID) REFERENCES dbo.tbSupplier(SubID)
);

CREATE TABLE dbo.tblPurchaseJoin (
    PurchaseJoinID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    PurchaseID INT NOT NULL,
    Price DECIMAL(18, 4) NULL,
    Qty INT NULL,
    TotalAmt DECIMAL(18, 4) NULL,
    ProductID INT NULL,
    CONSTRAINT FK_tblPurchaseJoin_tblPurchase FOREIGN KEY (PurchaseID) REFERENCES dbo.tblPurchase(PurchaseID),
    CONSTRAINT FK_tblPurchaseJoin_tblProduct FOREIGN KEY (ProductID) REFERENCES dbo.tblProduct(PID)
);

CREATE TABLE dbo.tblCompany (
    CompanyID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    CompanyName NVARCHAR(30) NULL,
    Country NVARCHAR(255) NULL,
    City NVARCHAR(100) NULL,
    Addres NVARCHAR(255) NULL,
    ContactNo NVARCHAR(255) NULL,
    Email NVARCHAR(255) NULL,
    TIN NVARCHAR(255) NULL,
    ST NVARCHAR(255) NULL,
    CIN NVARCHAR(255) NULL,
    Pic NVARCHAR(255) NULL
);

CREATE TABLE dbo.tblEmployee (
    EID INT NOT NULL PRIMARY KEY,
    EmployeeID NVARCHAR(255) NOT NULL,
    EmployeeName NVARCHAR(30) NULL,
    Gender NVARCHAR(1) NULL,
    BirthDate DATETIME2 NULL,
    ContactNo NVARCHAR(255) NULL,
    City NVARCHAR(100) NULL,
    Addres NVARCHAR(255) NULL,
    Country NVARCHAR(50) NULL,
    RegisterDate DATETIME2 NULL,
    Email NVARCHAR(255) NULL,
    Pic NVARCHAR(255) NULL
);

CREATE TABLE dbo.tbStaff (
    StaffID INT NOT NULL PRIMARY KEY,
    StaffName NVARCHAR(30) NULL,
    Gender NVARCHAR(1) NULL,
    BirthDate DATETIME2 NULL,
    Phone NVARCHAR(30) NULL,
    StaffAddress NVARCHAR(255) NULL,
    StaffPosition NVARCHAR(30) NULL,
    Salary FLOAT NULL,
    HiredDate DATETIME2 NULL,
    Status NVARCHAR(30) NULL
);

CREATE TABLE dbo.tblUser (
    UserID NVARCHAR(255) NOT NULL PRIMARY KEY,
    UserName NVARCHAR(50) NULL,
    Password NVARCHAR(255) NULL,
    UserType NVARCHAR(255) NULL,
    Email NVARCHAR(255) NULL,
    ContactNo NVARCHAR(255) NULL
);

CREATE TABLE dbo.tbUser (
    ID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Username NVARCHAR(30) NULL,
    Userpassword NVARCHAR(30) NULL,
    UserPosition NVARCHAR(30) NULL,
    StaffID INT NULL,
    CONSTRAINT FK_tbUser_tbStaff FOREIGN KEY (StaffID) REFERENCES dbo.tbStaff(StaffID)
);

CREATE TABLE dbo.tblTempStocks (
    TEMPID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    ProductID INT NULL,
    Qty SMALLINT NULL,
    CONSTRAINT FK_tblTempStocks_tblProduct FOREIGN KEY (ProductID) REFERENCES dbo.tblProduct(PID)
);

CREATE TABLE dbo.tbImport (
    ImportID INT NOT NULL PRIMARY KEY,
    StaffID INT NULL,
    SubID INT NULL,
    DateImport DATETIME2 NULL,
    TotalAmount FLOAT NULL,
    CONSTRAINT FK_tbImport_tbStaff FOREIGN KEY (StaffID) REFERENCES dbo.tbStaff(StaffID),
    CONSTRAINT FK_tbImport_tbSupplier FOREIGN KEY (SubID) REFERENCES dbo.tbSupplier(SubID)
);

CREATE TABLE dbo.Spares (
    ID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Category NVARCHAR(255) NULL,
    Description NVARCHAR(255) NULL,
    Model NVARCHAR(255) NULL,
    QTy NVARCHAR(255) NULL
);

CREATE TABLE dbo.Buildjoin (
    JoinID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    InvoiceID INT NULL,
    ProductID INT NULL,
    CostPrice DECIMAL(18, 4) NULL,
    SellingPrice DECIMAL(18, 4) NULL,
    Margin INT NULL,
    Qty INT NULL,
    Amount INT NULL,
    DiscountPer DECIMAL(18, 4) NULL,
    DiscountAmt DECIMAL(18, 4) NULL,
    VATPer DECIMAL(18, 4) NULL,
    VATAmt DECIMAL(18, 4) NULL,
    TotalAmount DECIMAL(18, 4) NULL,
    PurchaseNo NVARCHAR(255) NULL
);

CREATE TABLE dbo.BuildRecord (
    BuildRecordID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    InvoiceNo NVARCHAR(255) NULL,
    InvoiceDate DATETIME2 NULL,
    CustomerName NVARCHAR(255) NULL,
    Remarks NVARCHAR(255) NULL,
    PurchaseNo NVARCHAR(255) NULL,
    Vendor NVARCHAR(255) NULL,
    InvDate DATETIME2 NULL,
    Description NVARCHAR(MAX) NULL,
    ProductID NVARCHAR(255) NULL,
    ProductName NVARCHAR(255) NULL,
    Qty NVARCHAR(255) NULL,
    Model NVARCHAR(255) NULL,
    SystemName NVARCHAR(255) NULL,
    CompQty NVARCHAR(255) NULL,
    Comp NVARCHAR(255) NULL,
    EngName NVARCHAR(255) NULL,
    MacId NVARCHAR(255) NULL
);

CREATE TABLE dbo.BuildRecordSerial (
    BuildRecordSerialID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    BuildRecordID INT NOT NULL,
    SerialNo NVARCHAR(255) NOT NULL,
    SortOrder INT NOT NULL,
    CONSTRAINT FK_BuildRecordSerial_BuildRecord FOREIGN KEY (BuildRecordID) REFERENCES dbo.BuildRecord(BuildRecordID)
);
