-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: auksales_web
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `accountmasters`
--

DROP TABLE IF EXISTS `accountmasters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `accountmasters` (
  `AccountID` int(11) NOT NULL AUTO_INCREMENT,
  `AccountCode` varchar(100) NOT NULL,
  `AccountName` varchar(250) NOT NULL,
  `AccountType` varchar(100) DEFAULT NULL,
  `ParentAccount` varchar(250) DEFAULT NULL,
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`AccountID`),
  UNIQUE KEY `UX_accountmasters_Code` (`AccountCode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `buildcomponents`
--

DROP TABLE IF EXISTS `buildcomponents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `buildcomponents` (
  `BuildComponentID` int(11) NOT NULL AUTO_INCREMENT,
  `BuildID` varchar(50) NOT NULL,
  `InvoiceID` varchar(50) NOT NULL,
  `InvoiceLineID` varchar(50) DEFAULT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `CategoryName` varchar(150) DEFAULT NULL,
  `PurchaseNo` varchar(100) DEFAULT NULL,
  `VendorName` varchar(250) DEFAULT NULL,
  `VendorInvNo` varchar(150) DEFAULT NULL,
  `VendorInvDate` varchar(30) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `SerialNumbers` longtext DEFAULT NULL,
  PRIMARY KEY (`BuildComponentID`),
  KEY `IX_buildcomponents_BuildID` (`BuildID`),
  KEY `IX_buildcomponents_InvoiceID` (`InvoiceID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `buildlines`
--

DROP TABLE IF EXISTS `buildlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `buildlines` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `JoinID` longtext DEFAULT NULL,
  `InvoiceID` longtext DEFAULT NULL,
  `ProductID` longtext DEFAULT NULL,
  `CostPrice` longtext DEFAULT NULL,
  `SellingPrice` longtext DEFAULT NULL,
  `Margin` longtext DEFAULT NULL,
  `Qty` longtext DEFAULT NULL,
  `Amount` longtext DEFAULT NULL,
  `DiscountPer` longtext DEFAULT NULL,
  `DiscountAmt` longtext DEFAULT NULL,
  `VATPer` longtext DEFAULT NULL,
  `VATAmt` longtext DEFAULT NULL,
  `TotalAmount` longtext DEFAULT NULL,
  `PurchaseNo` longtext DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `buildrecords`
--

DROP TABLE IF EXISTS `buildrecords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `buildrecords` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `InvoiceNo` longtext DEFAULT NULL,
  `InvoiceDate` longtext DEFAULT NULL,
  `CustomerName` longtext DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  `PurchaseNo` longtext DEFAULT NULL,
  `Vendor` longtext DEFAULT NULL,
  `InvDate` longtext DEFAULT NULL,
  `Description` longtext DEFAULT NULL,
  `ProductID` longtext DEFAULT NULL,
  `ProductName` longtext DEFAULT NULL,
  `Qty` longtext DEFAULT NULL,
  `SlNo1` longtext DEFAULT NULL,
  `SlNo2` longtext DEFAULT NULL,
  `SlNo3` longtext DEFAULT NULL,
  `SlNo4` longtext DEFAULT NULL,
  `SlNo5` longtext DEFAULT NULL,
  `SlNo6` longtext DEFAULT NULL,
  `SlNo7` longtext DEFAULT NULL,
  `SlNo8` longtext DEFAULT NULL,
  `SlNo9` longtext DEFAULT NULL,
  `SlNo10` longtext DEFAULT NULL,
  `SlNo11` longtext DEFAULT NULL,
  `SlNo12` longtext DEFAULT NULL,
  `SlNo13` longtext DEFAULT NULL,
  `SlNo14` longtext DEFAULT NULL,
  `SlNo15` longtext DEFAULT NULL,
  `SlNo16` longtext DEFAULT NULL,
  `SlNo17` longtext DEFAULT NULL,
  `SlNo18` longtext DEFAULT NULL,
  `SlNo19` longtext DEFAULT NULL,
  `SlNo20` longtext DEFAULT NULL,
  `Model` longtext DEFAULT NULL,
  `SystemName` longtext DEFAULT NULL,
  `CompQty` longtext DEFAULT NULL,
  `Comp` longtext DEFAULT NULL,
  `EngName` longtext DEFAULT NULL,
  `MacId` longtext DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `buildtracking`
--

DROP TABLE IF EXISTS `buildtracking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `buildtracking` (
  `BuildID` int(11) NOT NULL AUTO_INCREMENT,
  `InvoiceID` varchar(50) NOT NULL,
  `InvoiceNo` varchar(100) DEFAULT NULL,
  `CustomerName` varchar(250) DEFAULT NULL,
  `AssignedTo` varchar(150) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Open',
  `BuildStartDate` varchar(30) DEFAULT NULL,
  `BuildEndDate` varchar(30) DEFAULT NULL,
  `SystemName` varchar(150) DEFAULT NULL,
  `Model` varchar(150) DEFAULT NULL,
  `SerialNumbers` longtext DEFAULT NULL,
  `MacId` varchar(150) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  `UpdatedOn` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`BuildID`),
  KEY `IX_buildtracking_InvoiceID` (`InvoiceID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categories` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `CategoryID` longtext DEFAULT NULL,
  `CategoryName` longtext DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `company`
--

DROP TABLE IF EXISTS `company`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `company` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `CompanyID` longtext DEFAULT NULL,
  `CompanyName` longtext DEFAULT NULL,
  `Country` longtext DEFAULT NULL,
  `City` longtext DEFAULT NULL,
  `Addres` longtext DEFAULT NULL,
  `ContactNo` longtext DEFAULT NULL,
  `Email` longtext DEFAULT NULL,
  `TIN` longtext DEFAULT NULL,
  `ST` longtext DEFAULT NULL,
  `CIN` longtext DEFAULT NULL,
  `AccountingMode` varchar(50) DEFAULT NULL,
  `ComplianceMode` varchar(50) DEFAULT NULL,
  `GspProvider` varchar(150) DEFAULT NULL,
  `GspClientId` varchar(200) DEFAULT NULL,
  `GspClientSecret` varchar(300) DEFAULT NULL,
  `GspUserName` varchar(200) DEFAULT NULL,
  `GspPassword` varchar(300) DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `customerdclines`
--

DROP TABLE IF EXISTS `customerdclines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customerdclines` (
  `CustomerDcLineID` int(11) NOT NULL AUTO_INCREMENT,
  `CustomerDcID` varchar(50) NOT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`CustomerDcLineID`),
  KEY `IX_customerdclines_DcID` (`CustomerDcID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `customerdcs`
--

DROP TABLE IF EXISTS `customerdcs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customerdcs` (
  `CustomerDcID` int(11) NOT NULL AUTO_INCREMENT,
  `CustomerDcNo` varchar(100) NOT NULL,
  `DcDate` varchar(30) DEFAULT NULL,
  `SalesOrderID` varchar(50) DEFAULT NULL,
  `SalesOrderNo` varchar(100) DEFAULT NULL,
  `ProductionOrderID` varchar(50) DEFAULT NULL,
  `ProductionOrderNo` varchar(100) DEFAULT NULL,
  `CustomerID` varchar(50) DEFAULT NULL,
  `CustomerName` varchar(250) DEFAULT NULL,
  `CustomerPoNo` varchar(150) DEFAULT NULL,
  `CustomerPoDate` varchar(30) DEFAULT NULL,
  `DispatchFrom` varchar(150) DEFAULT NULL,
  `VehicleNo` varchar(100) DEFAULT NULL,
  `Transporter` varchar(250) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`CustomerDcID`),
  KEY `IX_customerdcs_SalesOrderID` (`SalesOrderID`),
  KEY `IX_customerdcs_ProductionOrderID` (`ProductionOrderID`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `customerlabourgrnlines`
--

DROP TABLE IF EXISTS `customerlabourgrnlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customerlabourgrnlines` (
  `CustomerLabourGrnLineID` int(11) NOT NULL AUTO_INCREMENT,
  `CustomerLabourGrnID` varchar(50) NOT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`CustomerLabourGrnLineID`),
  KEY `IX_customerlabourgrnlines_GrnID` (`CustomerLabourGrnID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `customerlabourgrns`
--

DROP TABLE IF EXISTS `customerlabourgrns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customerlabourgrns` (
  `CustomerLabourGrnID` int(11) NOT NULL AUTO_INCREMENT,
  `CustomerLabourGrnNo` varchar(100) NOT NULL,
  `GrnDate` varchar(30) DEFAULT NULL,
  `CustomerID` varchar(50) DEFAULT NULL,
  `CustomerName` varchar(250) DEFAULT NULL,
  `CustomerDcNo` varchar(100) DEFAULT NULL,
  `CustomerDcDate` varchar(30) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `Remarks` longtext DEFAULT NULL,
  `SalesOrderID` varchar(50) DEFAULT NULL,
  `SalesOrderNo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`CustomerLabourGrnID`),
  KEY `IX_customerlabourgrns_No` (`CustomerLabourGrnNo`),
  KEY `IX_customerlabourgrns_Customer` (`CustomerID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customers` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `CID` longtext DEFAULT NULL,
  `CustomerID` longtext DEFAULT NULL,
  `CustomerName` longtext DEFAULT NULL,
  `ContactNo` longtext DEFAULT NULL,
  `LandlinePhone` longtext DEFAULT NULL,
  `Addres` longtext DEFAULT NULL,
  `City` longtext DEFAULT NULL,
  `StateProvince` longtext DEFAULT NULL,
  `Country` longtext DEFAULT NULL,
  `Email` longtext DEFAULT NULL,
  `GSTTIN` longtext DEFAULT NULL,
  `ShippingAddress` longtext DEFAULT NULL,
  `CustomerType` varchar(250) DEFAULT NULL,
  `ContactPerson` varchar(250) DEFAULT NULL,
  `Pincode` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ewaybills`
--

DROP TABLE IF EXISTS `ewaybills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ewaybills` (
  `EWayBillID` int(11) NOT NULL AUTO_INCREMENT,
  `EWayBillNo` varchar(100) NOT NULL,
  `EWayBillDate` varchar(30) DEFAULT NULL,
  `ReferenceType` varchar(50) DEFAULT NULL,
  `ReferenceID` varchar(50) DEFAULT NULL,
  `ReferenceNo` varchar(100) DEFAULT NULL,
  `CustomerID` varchar(50) DEFAULT NULL,
  `CustomerName` varchar(250) DEFAULT NULL,
  `DocumentDate` varchar(30) DEFAULT NULL,
  `TransportMode` varchar(50) DEFAULT NULL,
  `VehicleNo` varchar(100) DEFAULT NULL,
  `Transporter` varchar(250) DEFAULT NULL,
  `TransporterId` varchar(100) DEFAULT NULL,
  `DistanceKm` varchar(50) DEFAULT NULL,
  `ReasonForTransport` varchar(150) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`EWayBillID`),
  KEY `IX_ewaybills_Reference` (`ReferenceType`,`ReferenceID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `indiancompliance`
--

DROP TABLE IF EXISTS `indiancompliance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `indiancompliance` (
  `ComplianceID` int(11) NOT NULL AUTO_INCREMENT,
  `InvoiceID` varchar(50) NOT NULL,
  `InvoiceNo` varchar(100) DEFAULT NULL,
  `ComplianceMode` varchar(50) DEFAULT NULL,
  `Irn` longtext DEFAULT NULL,
  `AckNo` varchar(150) DEFAULT NULL,
  `AckDate` varchar(50) DEFAULT NULL,
  `QrCodeText` longtext DEFAULT NULL,
  `EWayBillNo` varchar(150) DEFAULT NULL,
  `EWayBillDate` varchar(50) DEFAULT NULL,
  `EWayBillValidUntil` varchar(50) DEFAULT NULL,
  `VehicleNo` varchar(100) DEFAULT NULL,
  `TransportMode` varchar(100) DEFAULT NULL,
  `TransporterId` varchar(100) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Pending',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ComplianceID`),
  UNIQUE KEY `UX_indiancompliance_InvoiceID` (`InvoiceID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `invoicelines`
--

DROP TABLE IF EXISTS `invoicelines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `invoicelines` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `JoinID` longtext DEFAULT NULL,
  `InvoiceID` longtext DEFAULT NULL,
  `ProductID` longtext DEFAULT NULL,
  `CostPrice` longtext DEFAULT NULL,
  `SellingPrice` longtext DEFAULT NULL,
  `Margin` longtext DEFAULT NULL,
  `Qty` longtext DEFAULT NULL,
  `Amount` longtext DEFAULT NULL,
  `DiscountPer` longtext DEFAULT NULL,
  `DiscountAmt` longtext DEFAULT NULL,
  `VATPer` longtext DEFAULT NULL,
  `VATAmt` longtext DEFAULT NULL,
  `TotalAmount` longtext DEFAULT NULL,
  `PurchaseNo` longtext DEFAULT NULL,
  `InvDate` longtext DEFAULT NULL,
  `ProductName` longtext DEFAULT NULL,
  `Vendor` longtext DEFAULT NULL,
  `QtyStock` longtext DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `invoices` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `InvoiceID` longtext DEFAULT NULL,
  `InvoiceNo` longtext DEFAULT NULL,
  `InvoiceDate` longtext DEFAULT NULL,
  `CustomerID` longtext DEFAULT NULL,
  `SalesManID` longtext DEFAULT NULL,
  `GrandTotal` longtext DEFAULT NULL,
  `TotalPaid` longtext DEFAULT NULL,
  `Balance` longtext DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  `PurchaseNo` longtext DEFAULT NULL,
  `Vendor` longtext DEFAULT NULL,
  `InvDate` longtext DEFAULT NULL,
  `Description` longtext DEFAULT NULL,
  `Invoice1` longtext DEFAULT NULL,
  `Invoice2` longtext DEFAULT NULL,
  `Invoice3` longtext DEFAULT NULL,
  `Invoice1T` longtext DEFAULT NULL,
  `Invoice2T` longtext DEFAULT NULL,
  `Invoice3T` longtext DEFAULT NULL,
  `AukMd` longtext DEFAULT NULL,
  `invno` longtext DEFAULT NULL,
  `WO1` longtext DEFAULT NULL,
  `WO2` longtext DEFAULT NULL,
  `WOTotal` longtext DEFAULT NULL,
  `Status` longtext DEFAULT NULL,
  `CompletedOn` longtext DEFAULT NULL,
  `CustomerPoNo` longtext DEFAULT NULL,
  `CustomerPoDate` longtext DEFAULT NULL,
  `CustomerDcID` longtext DEFAULT NULL,
  `CustomerDcNo` longtext DEFAULT NULL,
  `Currency` varchar(20) DEFAULT NULL,
  `ExchangeRate` varchar(50) DEFAULT NULL,
  `InrEquivalent` varchar(50) DEFAULT NULL,
  `SalesOrderID` varchar(50) DEFAULT NULL,
  `SalesOrderNo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `journalvoucherlines`
--

DROP TABLE IF EXISTS `journalvoucherlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `journalvoucherlines` (
  `JournalVoucherLineID` int(11) NOT NULL AUTO_INCREMENT,
  `JournalVoucherID` varchar(50) NOT NULL,
  `AccountID` varchar(50) DEFAULT NULL,
  `AccountName` varchar(250) DEFAULT NULL,
  `Debit` varchar(50) DEFAULT NULL,
  `Credit` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`JournalVoucherLineID`),
  KEY `IX_journalvoucherlines_VoucherID` (`JournalVoucherID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `journalvouchers`
--

DROP TABLE IF EXISTS `journalvouchers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `journalvouchers` (
  `JournalVoucherID` int(11) NOT NULL AUTO_INCREMENT,
  `VoucherNo` varchar(100) NOT NULL,
  `VoucherDate` varchar(30) DEFAULT NULL,
  `Narration` longtext DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Posted',
  PRIMARY KEY (`JournalVoucherID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ledgerentries`
--

DROP TABLE IF EXISTS `ledgerentries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ledgerentries` (
  `LedgerEntryID` int(11) NOT NULL AUTO_INCREMENT,
  `EntryDate` varchar(30) DEFAULT NULL,
  `PartyType` varchar(50) DEFAULT NULL,
  `PartyID` varchar(50) DEFAULT NULL,
  `PartyName` varchar(250) DEFAULT NULL,
  `ReferenceType` varchar(50) DEFAULT NULL,
  `ReferenceID` varchar(50) DEFAULT NULL,
  `ReferenceNo` varchar(100) DEFAULT NULL,
  `Debit` varchar(50) DEFAULT NULL,
  `Credit` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`LedgerEntryID`),
  KEY `IX_ledgerentries_Party` (`PartyType`,`PartyID`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manualstockadjustmentlines`
--

DROP TABLE IF EXISTS `manualstockadjustmentlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `manualstockadjustmentlines` (
  `ManualStockAdjustmentLineID` int(11) NOT NULL AUTO_INCREMENT,
  `ManualStockAdjustmentID` varchar(50) NOT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `QtyDirection` varchar(20) DEFAULT NULL,
  `StockBefore` varchar(50) DEFAULT NULL,
  `StockAfter` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ManualStockAdjustmentLineID`),
  KEY `IX_manualstockadjustmentlines_AdjustmentID` (`ManualStockAdjustmentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manualstockadjustments`
--

DROP TABLE IF EXISTS `manualstockadjustments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `manualstockadjustments` (
  `ManualStockAdjustmentID` int(11) NOT NULL AUTO_INCREMENT,
  `AdjustmentNo` varchar(100) NOT NULL,
  `AdjustmentDate` varchar(30) DEFAULT NULL,
  `EntryType` varchar(80) DEFAULT NULL,
  `EnteredBy` varchar(100) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ManualStockAdjustmentID`),
  KEY `IX_manualstockadjustments_No` (`AdjustmentNo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `materialissuelines`
--

DROP TABLE IF EXISTS `materialissuelines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `materialissuelines` (
  `IssueLineID` int(11) NOT NULL AUTO_INCREMENT,
  `IssueID` varchar(50) NOT NULL,
  `RequestLineID` varchar(50) DEFAULT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `RequestedQty` varchar(50) DEFAULT NULL,
  `IssueQty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`IssueLineID`),
  KEY `IX_materialissuelines_IssueID` (`IssueID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `materialissues`
--

DROP TABLE IF EXISTS `materialissues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `materialissues` (
  `IssueID` int(11) NOT NULL AUTO_INCREMENT,
  `IssueNo` varchar(100) NOT NULL,
  `IssueDate` varchar(30) DEFAULT NULL,
  `RequestID` varchar(50) DEFAULT NULL,
  `RequestNo` varchar(100) DEFAULT NULL,
  `Department` varchar(150) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `IssuedBy` varchar(150) DEFAULT NULL,
  `ReceivedBy` varchar(150) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`IssueID`),
  KEY `IX_materialissues_RequestID` (`RequestID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `materialrequestlines`
--

DROP TABLE IF EXISTS `materialrequestlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `materialrequestlines` (
  `RequestLineID` int(11) NOT NULL AUTO_INCREMENT,
  `RequestID` varchar(50) NOT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `RequestedQty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`RequestLineID`),
  KEY `IX_materialrequestlines_RequestID` (`RequestID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `materialrequests`
--

DROP TABLE IF EXISTS `materialrequests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `materialrequests` (
  `RequestID` int(11) NOT NULL AUTO_INCREMENT,
  `RequestNo` varchar(100) NOT NULL,
  `RequestDate` varchar(30) DEFAULT NULL,
  `RequiredDate` varchar(30) DEFAULT NULL,
  `Department` varchar(150) DEFAULT NULL,
  `ProductionOrderID` varchar(50) DEFAULT NULL,
  `Purpose` varchar(250) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `RequestedBy` varchar(150) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`RequestID`),
  KEY `IX_materialrequests_RequestNo` (`RequestNo`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `materialreturnlines`
--

DROP TABLE IF EXISTS `materialreturnlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `materialreturnlines` (
  `ReturnLineID` int(11) NOT NULL AUTO_INCREMENT,
  `ReturnID` varchar(50) NOT NULL,
  `IssueLineID` varchar(50) DEFAULT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `IssuedQty` varchar(50) DEFAULT NULL,
  `PossibleQty` varchar(50) DEFAULT NULL,
  `ReturnQty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ReturnLineID`),
  KEY `IX_materialreturnlines_ReturnID` (`ReturnID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `materialreturns`
--

DROP TABLE IF EXISTS `materialreturns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `materialreturns` (
  `ReturnID` int(11) NOT NULL AUTO_INCREMENT,
  `ReturnNo` varchar(100) NOT NULL,
  `ReturnDate` varchar(30) DEFAULT NULL,
  `IssueID` varchar(50) DEFAULT NULL,
  `IssueNo` varchar(100) DEFAULT NULL,
  `ReturnedBy` varchar(150) DEFAULT NULL,
  `ReceivedBy` varchar(150) DEFAULT NULL,
  `ReturnTo` varchar(100) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ReturnID`),
  KEY `IX_materialreturns_IssueID` (`IssueID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `paymentreceipts`
--

DROP TABLE IF EXISTS `paymentreceipts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `paymentreceipts` (
  `PaymentReceiptID` int(11) NOT NULL AUTO_INCREMENT,
  `ReceiptNo` varchar(100) NOT NULL,
  `ReceiptDate` varchar(30) DEFAULT NULL,
  `PartyType` varchar(50) DEFAULT NULL,
  `PartyID` varchar(50) DEFAULT NULL,
  `PartyName` varchar(250) DEFAULT NULL,
  `ReferenceType` varchar(50) DEFAULT NULL,
  `ReferenceID` varchar(50) DEFAULT NULL,
  `ReferenceNo` varchar(100) DEFAULT NULL,
  `Amount` varchar(50) DEFAULT NULL,
  `PaymentMode` varchar(100) DEFAULT NULL,
  `InstrumentNo` varchar(100) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Posted',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`PaymentReceiptID`),
  KEY `IX_paymentreceipts_Party` (`PartyType`,`PartyID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `planninglines`
--

DROP TABLE IF EXISTS `planninglines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `planninglines` (
  `PlanLineID` int(11) NOT NULL AUTO_INCREMENT,
  `PlanID` varchar(50) NOT NULL,
  `InvoiceID` varchar(50) DEFAULT NULL,
  `InvoiceNo` varchar(100) DEFAULT NULL,
  `CustomerName` varchar(250) DEFAULT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `PlannedQty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `BomID` varchar(50) DEFAULT NULL,
  `BomNo` varchar(100) DEFAULT NULL,
  `RoutingID` varchar(50) DEFAULT NULL,
  `RoutingName` varchar(150) DEFAULT NULL,
  `PlannedStartDate` varchar(30) DEFAULT NULL,
  `PlannedDueDate` varchar(30) DEFAULT NULL,
  `Priority` varchar(50) DEFAULT NULL,
  `ProductionOrderID` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  `SalesOrderID` varchar(50) DEFAULT NULL,
  `SalesOrderNo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`PlanLineID`),
  KEY `IX_planninglines_PlanID` (`PlanID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `planningplans`
--

DROP TABLE IF EXISTS `planningplans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `planningplans` (
  `PlanID` int(11) NOT NULL AUTO_INCREMENT,
  `PlanNo` varchar(100) NOT NULL,
  `PlanDate` varchar(30) DEFAULT NULL,
  `FromDate` varchar(30) DEFAULT NULL,
  `ToDate` varchar(30) DEFAULT NULL,
  `Planner` varchar(150) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`PlanID`),
  KEY `IX_planningplans_PlanNo` (`PlanNo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `printprofiles`
--

DROP TABLE IF EXISTS `printprofiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `printprofiles` (
  `ProfileID` int(11) NOT NULL AUTO_INCREMENT,
  `ProfileName` varchar(150) NOT NULL,
  `CompanyName` varchar(250) DEFAULT NULL,
  `LogoPath` varchar(300) DEFAULT NULL,
  `Address` longtext DEFAULT NULL,
  `Phone` varchar(100) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `GSTIN` varchar(100) DEFAULT NULL,
  `StateName` varchar(100) DEFAULT NULL,
  `StateCode` varchar(20) DEFAULT NULL,
  `IECNo` varchar(100) DEFAULT NULL,
  `BankDetails` longtext DEFAULT NULL,
  `Terms` longtext DEFAULT NULL,
  `FooterText` longtext DEFAULT NULL,
  `IsDefault` varchar(10) NOT NULL DEFAULT '0',
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  PRIMARY KEY (`ProfileID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `printtemplates`
--

DROP TABLE IF EXISTS `printtemplates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `printtemplates` (
  `TemplateID` int(11) NOT NULL AUTO_INCREMENT,
  `TemplateName` varchar(150) NOT NULL,
  `DocumentType` varchar(80) NOT NULL,
  `ProfileID` varchar(50) DEFAULT NULL,
  `CustomerID` varchar(50) DEFAULT NULL,
  `SupplierID` varchar(50) DEFAULT NULL,
  `InvoicePrefix` varchar(50) DEFAULT NULL,
  `TitleText` varchar(150) DEFAULT NULL,
  `CopyText` varchar(100) DEFAULT NULL,
  `ShowLogo` varchar(10) NOT NULL DEFAULT '1',
  `ShowGST` varchar(10) NOT NULL DEFAULT '1',
  `ShowBank` varchar(10) NOT NULL DEFAULT '0',
  `ShowSignature` varchar(10) NOT NULL DEFAULT '1',
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`TemplateID`),
  KEY `IX_printtemplates_DocumentType` (`DocumentType`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `productionbomitems`
--

DROP TABLE IF EXISTS `productionbomitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productionbomitems` (
  `BomItemID` int(11) NOT NULL AUTO_INCREMENT,
  `BomID` varchar(50) NOT NULL,
  `RawProductID` varchar(100) DEFAULT NULL,
  `RawProductName` varchar(250) DEFAULT NULL,
  `RequiredQty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `ScrapPercent` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`BomItemID`),
  KEY `IX_productionbomitems_BomID` (`BomID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `productionboms`
--

DROP TABLE IF EXISTS `productionboms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productionboms` (
  `BomID` int(11) NOT NULL AUTO_INCREMENT,
  `BomNo` varchar(100) NOT NULL,
  `FinishedProductID` varchar(100) NOT NULL,
  `FinishedProductName` varchar(250) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `RoutingID` varchar(50) DEFAULT NULL,
  `RoutingName` varchar(150) DEFAULT NULL,
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`BomID`),
  KEY `IX_productionboms_ProductID` (`FinishedProductID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `productionmaterials`
--

DROP TABLE IF EXISTS `productionmaterials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productionmaterials` (
  `ProductionMaterialID` int(11) NOT NULL AUTO_INCREMENT,
  `ProductionOrderID` varchar(50) NOT NULL,
  `RawProductID` varchar(100) DEFAULT NULL,
  `RawProductName` varchar(250) DEFAULT NULL,
  `RequiredQty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `SourceGRN` varchar(100) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ProductionMaterialID`),
  KEY `IX_productionmaterials_OrderID` (`ProductionOrderID`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `productionoperationmasters`
--

DROP TABLE IF EXISTS `productionoperationmasters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productionoperationmasters` (
  `OperationID` int(11) NOT NULL AUTO_INCREMENT,
  `OperationName` varchar(150) NOT NULL,
  `Workstation` varchar(150) DEFAULT NULL,
  `EstimatedHours` varchar(50) DEFAULT NULL,
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`OperationID`)
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `productionoperations`
--

DROP TABLE IF EXISTS `productionoperations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productionoperations` (
  `ProductionOperationID` int(11) NOT NULL AUTO_INCREMENT,
  `ProductionOrderID` varchar(50) NOT NULL,
  `StepNo` varchar(50) DEFAULT NULL,
  `OperationName` varchar(150) DEFAULT NULL,
  `Workstation` varchar(150) DEFAULT NULL,
  `EstimatedHours` varchar(50) DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  `StartTime` varchar(30) DEFAULT NULL,
  `EndTime` varchar(30) DEFAULT NULL,
  `ActualHours` varchar(50) DEFAULT NULL,
  `CompletedQty` varchar(50) DEFAULT NULL,
  `AcceptedQty` varchar(50) DEFAULT NULL,
  `RejectedQty` varchar(50) DEFAULT NULL,
  `AttentionRequired` varchar(10) DEFAULT NULL,
  `AttentionRemark` longtext DEFAULT NULL,
  PRIMARY KEY (`ProductionOperationID`),
  KEY `IX_productionoperations_OrderID` (`ProductionOrderID`)
) ENGINE=InnoDB AUTO_INCREMENT=162 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `productionorders`
--

DROP TABLE IF EXISTS `productionorders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productionorders` (
  `ProductionOrderID` int(11) NOT NULL AUTO_INCREMENT,
  `ProductionOrderNo` varchar(100) NOT NULL,
  `InvoiceID` varchar(50) DEFAULT NULL,
  `InvoiceNo` varchar(100) DEFAULT NULL,
  `CustomerName` varchar(250) DEFAULT NULL,
  `ProcessProductID` varchar(100) DEFAULT NULL,
  `ProcessProductName` varchar(250) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `StartDate` varchar(30) DEFAULT NULL,
  `DueDate` varchar(30) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  `RoutingID` varchar(50) DEFAULT NULL,
  `RoutingName` varchar(150) DEFAULT NULL,
  `BomID` varchar(50) DEFAULT NULL,
  `BomNo` varchar(100) DEFAULT NULL,
  `ProductionType` varchar(50) DEFAULT NULL,
  `SubcontractSupplierID` varchar(50) DEFAULT NULL,
  `SubcontractSupplierName` varchar(250) DEFAULT NULL,
  `SubcontractOutDate` varchar(30) DEFAULT NULL,
  `SubcontractReceiptNo` varchar(100) DEFAULT NULL,
  `SubcontractReceiptDate` varchar(30) DEFAULT NULL,
  `WarehouseReceiptNo` varchar(100) DEFAULT NULL,
  `WarehouseReceiptDate` varchar(30) DEFAULT NULL,
  `WarehouseLocation` varchar(100) DEFAULT NULL,
  `FinishedStockPosted` varchar(10) DEFAULT NULL,
  `SalesOrderID` varchar(50) DEFAULT NULL,
  `SalesOrderNo` varchar(100) DEFAULT NULL,
  `CommittedDate` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`ProductionOrderID`),
  KEY `IX_productionorders_InvoiceID` (`InvoiceID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `productionroutingoperations`
--

DROP TABLE IF EXISTS `productionroutingoperations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productionroutingoperations` (
  `RoutingOperationID` int(11) NOT NULL AUTO_INCREMENT,
  `RoutingID` varchar(50) NOT NULL,
  `StepNo` varchar(50) DEFAULT NULL,
  `OperationID` varchar(50) DEFAULT NULL,
  `OperationName` varchar(150) DEFAULT NULL,
  `Workstation` varchar(150) DEFAULT NULL,
  `EstimatedHours` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`RoutingOperationID`),
  KEY `IX_productionroutingoperations_RoutingID` (`RoutingID`)
) ENGINE=InnoDB AUTO_INCREMENT=1825 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `productionroutings`
--

DROP TABLE IF EXISTS `productionroutings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productionroutings` (
  `RoutingID` int(11) NOT NULL AUTO_INCREMENT,
  `RoutingName` varchar(150) NOT NULL,
  `Description` longtext DEFAULT NULL,
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  PRIMARY KEY (`RoutingID`)
) ENGINE=InnoDB AUTO_INCREMENT=259 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `products` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `PID` longtext DEFAULT NULL,
  `ProductID` longtext DEFAULT NULL,
  `ProductName` longtext DEFAULT NULL,
  `SubcategoryID` longtext DEFAULT NULL,
  `CostPrice` longtext DEFAULT NULL,
  `SellingPrice` longtext DEFAULT NULL,
  `VAT` longtext DEFAULT NULL,
  `OpeningStock` longtext DEFAULT NULL,
  `HSN` longtext DEFAULT NULL,
  `SAC` longtext DEFAULT NULL,
  `ItemType` longtext DEFAULT NULL,
  `ItemGroup` longtext DEFAULT NULL,
  `Material` longtext DEFAULT NULL,
  `Specification` longtext DEFAULT NULL,
  `DrawingRevNo` varchar(100) DEFAULT NULL,
  `DrawingRevDate` varchar(30) DEFAULT NULL,
  `DrawingFileName` varchar(260) DEFAULT NULL,
  `DrawingOriginalFileName` varchar(260) DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3246 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `purchaselines`
--

DROP TABLE IF EXISTS `purchaselines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `purchaselines` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `PurchaseJoinID` longtext DEFAULT NULL,
  `PurchaseID` longtext DEFAULT NULL,
  `ProductID` longtext DEFAULT NULL,
  `USDPrice` longtext DEFAULT NULL,
  `Price` longtext DEFAULT NULL,
  `Qty` longtext DEFAULT NULL,
  `TotalAmt` longtext DEFAULT NULL,
  `SupplierPoLineID` longtext DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `purchases`
--

DROP TABLE IF EXISTS `purchases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `purchases` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `PurchaseID` longtext DEFAULT NULL,
  `PurchaseNo` longtext DEFAULT NULL,
  `PurchaseSeries` longtext DEFAULT NULL,
  `UsdRate` longtext DEFAULT NULL,
  `PurchaseDate` longtext DEFAULT NULL,
  `PurchaseType` longtext DEFAULT NULL,
  `SupplierID` longtext DEFAULT NULL,
  `SubTotal` longtext DEFAULT NULL,
  `DiscountPer` longtext DEFAULT NULL,
  `DiscountAmt` longtext DEFAULT NULL,
  `GSTPer` longtext DEFAULT NULL,
  `GSTAmt` longtext DEFAULT NULL,
  `PreviousDue` longtext DEFAULT NULL,
  `FreightCharges` longtext DEFAULT NULL,
  `OtherCharges` longtext DEFAULT NULL,
  `GrandTotal` longtext DEFAULT NULL,
  `TotalPayment` longtext DEFAULT NULL,
  `PaymentDue` longtext DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  `ProductName` longtext DEFAULT NULL,
  `InvNo` longtext DEFAULT NULL,
  `InvDate` longtext DEFAULT NULL,
  `Payment` longtext DEFAULT NULL,
  `PaymentDate` longtext DEFAULT NULL,
  `SupplierPoID` longtext DEFAULT NULL,
  `SupplierPoNo` longtext DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `qualityinspections`
--

DROP TABLE IF EXISTS `qualityinspections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qualityinspections` (
  `InspectionID` int(11) NOT NULL AUTO_INCREMENT,
  `InspectionNo` varchar(100) NOT NULL,
  `InspectionDate` varchar(30) DEFAULT NULL,
  `InspectionType` varchar(50) DEFAULT NULL,
  `ReferenceType` varchar(50) DEFAULT NULL,
  `ReferenceID` varchar(50) DEFAULT NULL,
  `ReferenceNo` varchar(100) DEFAULT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `AcceptedQty` varchar(50) DEFAULT NULL,
  `RejectedQty` varchar(50) DEFAULT NULL,
  `ReworkQty` varchar(50) DEFAULT NULL,
  `Inspector` varchar(150) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `Observation` longtext DEFAULT NULL,
  `CorrectiveAction` longtext DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`InspectionID`),
  KEY `IX_qualityinspections_InspectionNo` (`InspectionNo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `salesmen`
--

DROP TABLE IF EXISTS `salesmen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `salesmen` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `SID` longtext DEFAULT NULL,
  `SalesmanID` longtext DEFAULT NULL,
  `SalesManName` longtext DEFAULT NULL,
  `ContactNo` longtext DEFAULT NULL,
  `City` longtext DEFAULT NULL,
  `Email` longtext DEFAULT NULL,
  `Commission` longtext DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `salesorderlines`
--

DROP TABLE IF EXISTS `salesorderlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `salesorderlines` (
  `SalesOrderLineID` int(11) NOT NULL AUTO_INCREMENT,
  `SalesOrderID` varchar(50) NOT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `SellingPrice` varchar(50) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `Amount` varchar(50) DEFAULT NULL,
  `GSTPer` varchar(50) DEFAULT NULL,
  `GSTAmt` varchar(50) DEFAULT NULL,
  `TotalAmount` varchar(50) DEFAULT NULL,
  `DueDate` varchar(30) DEFAULT NULL,
  `CommittedDate` varchar(30) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`SalesOrderLineID`),
  KEY `IX_salesorderlines_OrderID` (`SalesOrderID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `salesorders`
--

DROP TABLE IF EXISTS `salesorders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `salesorders` (
  `SalesOrderID` int(11) NOT NULL AUTO_INCREMENT,
  `SalesOrderNo` varchar(100) NOT NULL,
  `OrderDate` varchar(30) DEFAULT NULL,
  `CustomerID` varchar(50) DEFAULT NULL,
  `SalesManID` varchar(50) DEFAULT NULL,
  `CustomerPoNo` varchar(150) DEFAULT NULL,
  `CustomerPoDate` varchar(30) DEFAULT NULL,
  `AukMd` varchar(150) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `TaxableValue` varchar(50) DEFAULT NULL,
  `GSTPer` varchar(50) DEFAULT NULL,
  `GSTAmt` varchar(50) DEFAULT NULL,
  `GrandTotal` varchar(50) DEFAULT NULL,
  `Description` longtext DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  `Currency` varchar(20) DEFAULT NULL,
  `ExchangeRate` varchar(50) DEFAULT NULL,
  `InrEquivalent` varchar(50) DEFAULT NULL,
  `OrderType` varchar(50) DEFAULT NULL,
  `CustomerDcNo` varchar(150) DEFAULT NULL,
  `CustomerDcDate` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`SalesOrderID`),
  KEY `IX_salesorders_OrderNo` (`SalesOrderNo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `salesordersplits`
--

DROP TABLE IF EXISTS `salesordersplits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `salesordersplits` (
  `SalesOrderSplitID` int(11) NOT NULL AUTO_INCREMENT,
  `SalesOrderID` varchar(50) NOT NULL,
  `SalesOrderLineID` varchar(50) NOT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `SplitQty` varchar(50) DEFAULT NULL,
  `DueDate` varchar(30) DEFAULT NULL,
  `CommittedDate` varchar(30) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`SalesOrderSplitID`),
  KEY `IX_salesordersplits_OrderID` (`SalesOrderID`),
  KEY `IX_salesordersplits_LineID` (`SalesOrderLineID`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `spares`
--

DROP TABLE IF EXISTS `spares`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `spares` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `ID` longtext DEFAULT NULL,
  `Category` longtext DEFAULT NULL,
  `Description` longtext DEFAULT NULL,
  `Model` longtext DEFAULT NULL,
  `QTy` longtext DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `staff` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `_empty` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `stockledger`
--

DROP TABLE IF EXISTS `stockledger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stockledger` (
  `StockLedgerID` int(11) NOT NULL AUTO_INCREMENT,
  `PostingDate` varchar(30) DEFAULT NULL,
  `MovementType` varchar(50) DEFAULT NULL,
  `DocumentType` varchar(80) DEFAULT NULL,
  `DocumentID` varchar(50) DEFAULT NULL,
  `DocumentNo` varchar(100) DEFAULT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `QtyIn` varchar(50) DEFAULT NULL,
  `QtyOut` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`StockLedgerID`),
  KEY `IX_stockledger_ProductID` (`ProductID`),
  KEY `IX_stockledger_Document` (`DocumentType`,`DocumentID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `subcategories`
--

DROP TABLE IF EXISTS `subcategories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subcategories` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `SubcategoryID` longtext DEFAULT NULL,
  `SubcategoryName` longtext DEFAULT NULL,
  `CategoryID` longtext DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `subcontractdispatches`
--

DROP TABLE IF EXISTS `subcontractdispatches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subcontractdispatches` (
  `SubcontractDispatchID` int(11) NOT NULL AUTO_INCREMENT,
  `DispatchNo` varchar(100) NOT NULL,
  `DispatchDate` varchar(30) DEFAULT NULL,
  `ProductionOrderID` varchar(50) DEFAULT NULL,
  `ProductionOrderNo` varchar(100) DEFAULT NULL,
  `SupplierID` varchar(50) DEFAULT NULL,
  `SupplierName` varchar(250) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`SubcontractDispatchID`),
  KEY `IX_subcontractdispatches_OrderID` (`ProductionOrderID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `subcontractdispatchlines`
--

DROP TABLE IF EXISTS `subcontractdispatchlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subcontractdispatchlines` (
  `SubcontractDispatchLineID` int(11) NOT NULL AUTO_INCREMENT,
  `SubcontractDispatchID` varchar(50) NOT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`SubcontractDispatchLineID`),
  KEY `IX_subcontractdispatchlines_DispatchID` (`SubcontractDispatchID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `subcontractreceiptlines`
--

DROP TABLE IF EXISTS `subcontractreceiptlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subcontractreceiptlines` (
  `SubcontractReceiptLineID` int(11) NOT NULL AUTO_INCREMENT,
  `SubcontractReceiptID` varchar(50) NOT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`SubcontractReceiptLineID`),
  KEY `IX_subcontractreceiptlines_ReceiptID` (`SubcontractReceiptID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `subcontractreceipts`
--

DROP TABLE IF EXISTS `subcontractreceipts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subcontractreceipts` (
  `SubcontractReceiptID` int(11) NOT NULL AUTO_INCREMENT,
  `ReceiptNo` varchar(100) NOT NULL,
  `ReceiptDate` varchar(30) DEFAULT NULL,
  `SubcontractDispatchID` varchar(50) DEFAULT NULL,
  `DispatchNo` varchar(100) DEFAULT NULL,
  `ProductionOrderID` varchar(50) DEFAULT NULL,
  `ProductionOrderNo` varchar(100) DEFAULT NULL,
  `SupplierID` varchar(50) DEFAULT NULL,
  `SupplierName` varchar(250) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`SubcontractReceiptID`),
  KEY `IX_subcontractreceipts_OrderID` (`ProductionOrderID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplierpolines`
--

DROP TABLE IF EXISTS `supplierpolines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `supplierpolines` (
  `SupplierPoLineID` int(11) NOT NULL AUTO_INCREMENT,
  `SupplierPoID` varchar(50) NOT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `ReceivedQty` varchar(50) DEFAULT NULL,
  `PendingQty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `Rate` varchar(50) DEFAULT NULL,
  `Amount` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`SupplierPoLineID`),
  KEY `IX_supplierpolines_PoID` (`SupplierPoID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplierpos`
--

DROP TABLE IF EXISTS `supplierpos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `supplierpos` (
  `SupplierPoID` int(11) NOT NULL AUTO_INCREMENT,
  `SupplierPoNo` varchar(100) NOT NULL,
  `PoDate` varchar(30) DEFAULT NULL,
  `QuotationID` varchar(50) DEFAULT NULL,
  `QuotationNo` varchar(100) DEFAULT NULL,
  `RfqID` varchar(50) DEFAULT NULL,
  `RfqNo` varchar(100) DEFAULT NULL,
  `ProductionOrderID` varchar(50) DEFAULT NULL,
  `ProductionOrderNo` varchar(100) DEFAULT NULL,
  `SupplierID` varchar(50) DEFAULT NULL,
  `SupplierName` varchar(250) DEFAULT NULL,
  `DeliveryDate` varchar(30) DEFAULT NULL,
  `PaymentTerms` varchar(250) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `SubTotal` varchar(50) DEFAULT NULL,
  `GSTPer` varchar(50) DEFAULT NULL,
  `GSTAmt` varchar(50) DEFAULT NULL,
  `GrandTotal` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`SupplierPoID`),
  KEY `IX_supplierpos_QuotationID` (`QuotationID`),
  KEY `IX_supplierpos_SupplierID` (`SupplierID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplierquotationlines`
--

DROP TABLE IF EXISTS `supplierquotationlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `supplierquotationlines` (
  `QuotationLineID` int(11) NOT NULL AUTO_INCREMENT,
  `QuotationID` varchar(50) NOT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `Qty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `Rate` varchar(50) DEFAULT NULL,
  `Amount` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`QuotationLineID`),
  KEY `IX_supplierquotationlines_QuotationID` (`QuotationID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplierquotations`
--

DROP TABLE IF EXISTS `supplierquotations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `supplierquotations` (
  `QuotationID` int(11) NOT NULL AUTO_INCREMENT,
  `QuotationNo` varchar(100) NOT NULL,
  `QuotationDate` varchar(30) DEFAULT NULL,
  `RfqID` varchar(50) DEFAULT NULL,
  `RfqNo` varchar(100) DEFAULT NULL,
  `ProductionOrderID` varchar(50) DEFAULT NULL,
  `ProductionOrderNo` varchar(100) DEFAULT NULL,
  `SupplierID` varchar(50) DEFAULT NULL,
  `SupplierName` varchar(250) DEFAULT NULL,
  `ValidUntil` varchar(30) DEFAULT NULL,
  `DeliveryDate` varchar(30) DEFAULT NULL,
  `PaymentTerms` varchar(250) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Received',
  `SubTotal` varchar(50) DEFAULT NULL,
  `GSTPer` varchar(50) DEFAULT NULL,
  `GSTAmt` varchar(50) DEFAULT NULL,
  `GrandTotal` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`QuotationID`),
  KEY `IX_supplierquotations_RfqID` (`RfqID`),
  KEY `IX_supplierquotations_SupplierID` (`SupplierID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `suppliers` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `SubID` longtext DEFAULT NULL,
  `SupplierID` longtext DEFAULT NULL,
  `SubName` longtext DEFAULT NULL,
  `SubAddress` longtext DEFAULT NULL,
  `OrgOrCo` longtext DEFAULT NULL,
  `SubPhone` longtext DEFAULT NULL,
  `LandlinePhone` longtext DEFAULT NULL,
  `City` longtext DEFAULT NULL,
  `StateProvince` longtext DEFAULT NULL,
  `Email` longtext DEFAULT NULL,
  `GSTTIN` longtext DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=283 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tempstocks`
--

DROP TABLE IF EXISTS `tempstocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tempstocks` (
  `_row_id` int(11) NOT NULL AUTO_INCREMENT,
  `TEMPID` longtext DEFAULT NULL,
  `ProductID` longtext DEFAULT NULL,
  `Qty` longtext DEFAULT NULL,
  PRIMARY KEY (`_row_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3246 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `toolissuelines`
--

DROP TABLE IF EXISTS `toolissuelines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toolissuelines` (
  `ToolIssueLineID` int(11) NOT NULL AUTO_INCREMENT,
  `ToolIssueID` varchar(50) NOT NULL,
  `ToolRequestLineID` varchar(50) DEFAULT NULL,
  `ToolResourceID` varchar(50) DEFAULT NULL,
  `ResourceCode` varchar(100) DEFAULT NULL,
  `ResourceName` varchar(250) DEFAULT NULL,
  `IssueQty` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ToolIssueLineID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `toolissues`
--

DROP TABLE IF EXISTS `toolissues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toolissues` (
  `ToolIssueID` int(11) NOT NULL AUTO_INCREMENT,
  `ToolIssueNo` varchar(100) NOT NULL,
  `IssueDate` varchar(30) DEFAULT NULL,
  `ToolRequestID` varchar(50) DEFAULT NULL,
  `ToolRequestNo` varchar(100) DEFAULT NULL,
  `ProductionOrderID` varchar(50) DEFAULT NULL,
  `ProductionOrderNo` varchar(100) DEFAULT NULL,
  `IssuedBy` varchar(150) DEFAULT NULL,
  `ReceivedBy` varchar(150) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ToolIssueID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `toolrequestlines`
--

DROP TABLE IF EXISTS `toolrequestlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toolrequestlines` (
  `ToolRequestLineID` int(11) NOT NULL AUTO_INCREMENT,
  `ToolRequestID` varchar(50) NOT NULL,
  `ToolResourceID` varchar(50) DEFAULT NULL,
  `ResourceCode` varchar(100) DEFAULT NULL,
  `ResourceName` varchar(250) DEFAULT NULL,
  `RequestedQty` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ToolRequestLineID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `toolrequests`
--

DROP TABLE IF EXISTS `toolrequests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toolrequests` (
  `ToolRequestID` int(11) NOT NULL AUTO_INCREMENT,
  `ToolRequestNo` varchar(100) NOT NULL,
  `RequestDate` varchar(30) DEFAULT NULL,
  `RequiredDate` varchar(30) DEFAULT NULL,
  `ProductionOrderID` varchar(50) DEFAULT NULL,
  `ProductionOrderNo` varchar(100) DEFAULT NULL,
  `Department` varchar(100) DEFAULT NULL,
  `RequestedBy` varchar(150) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ToolRequestID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `toolresources`
--

DROP TABLE IF EXISTS `toolresources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toolresources` (
  `ToolResourceID` int(11) NOT NULL AUTO_INCREMENT,
  `ResourceCode` varchar(100) NOT NULL,
  `ResourceName` varchar(250) NOT NULL,
  `ResourceType` varchar(50) NOT NULL,
  `SerialNo` varchar(150) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `CurrentLocation` varchar(150) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Available',
  `CalibrationDueDate` varchar(30) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  PRIMARY KEY (`ToolResourceID`),
  UNIQUE KEY `UX_toolresources_Code` (`ResourceCode`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `toolreturnlines`
--

DROP TABLE IF EXISTS `toolreturnlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toolreturnlines` (
  `ToolReturnLineID` int(11) NOT NULL AUTO_INCREMENT,
  `ToolReturnID` varchar(50) NOT NULL,
  `ToolIssueLineID` varchar(50) DEFAULT NULL,
  `ToolResourceID` varchar(50) DEFAULT NULL,
  `ResourceCode` varchar(100) DEFAULT NULL,
  `ResourceName` varchar(250) DEFAULT NULL,
  `ReturnQty` varchar(50) DEFAULT NULL,
  `ConditionOnReturn` varchar(100) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ToolReturnLineID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `toolreturns`
--

DROP TABLE IF EXISTS `toolreturns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toolreturns` (
  `ToolReturnID` int(11) NOT NULL AUTO_INCREMENT,
  `ToolReturnNo` varchar(100) NOT NULL,
  `ReturnDate` varchar(30) DEFAULT NULL,
  `ToolIssueID` varchar(50) DEFAULT NULL,
  `ToolIssueNo` varchar(100) DEFAULT NULL,
  `ReturnedBy` varchar(150) DEFAULT NULL,
  `ReceivedBy` varchar(150) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`ToolReturnID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `uommasters`
--

DROP TABLE IF EXISTS `uommasters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `uommasters` (
  `UomID` int(11) NOT NULL AUTO_INCREMENT,
  `UomName` varchar(50) NOT NULL,
  `Description` longtext DEFAULT NULL,
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  PRIMARY KEY (`UomID`),
  UNIQUE KEY `UX_uommasters_UomName` (`UomName`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `vendorrfqlines`
--

DROP TABLE IF EXISTS `vendorrfqlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vendorrfqlines` (
  `RfqLineID` int(11) NOT NULL AUTO_INCREMENT,
  `RfqID` varchar(50) NOT NULL,
  `ProductID` varchar(100) DEFAULT NULL,
  `ProductName` varchar(250) DEFAULT NULL,
  `RequiredQty` varchar(50) DEFAULT NULL,
  `Uom` varchar(50) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`RfqLineID`),
  KEY `IX_vendorrfqlines_RfqID` (`RfqID`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `vendorrfqs`
--

DROP TABLE IF EXISTS `vendorrfqs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vendorrfqs` (
  `RfqID` int(11) NOT NULL AUTO_INCREMENT,
  `RfqNo` varchar(100) NOT NULL,
  `RfqDate` varchar(30) DEFAULT NULL,
  `RequiredDate` varchar(30) DEFAULT NULL,
  `ProductionOrderID` varchar(50) DEFAULT NULL,
  `ProductionOrderNo` varchar(100) DEFAULT NULL,
  `SupplierID` varchar(50) DEFAULT NULL,
  `SupplierName` varchar(250) DEFAULT NULL,
  `Status` varchar(50) NOT NULL DEFAULT 'Draft',
  `RequestedBy` varchar(150) DEFAULT NULL,
  `Remarks` longtext DEFAULT NULL,
  PRIMARY KEY (`RfqID`),
  KEY `IX_vendorrfqs_RfqNo` (`RfqNo`),
  KEY `IX_vendorrfqs_ProductionOrderID` (`ProductionOrderID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `warehousemasters`
--

DROP TABLE IF EXISTS `warehousemasters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `warehousemasters` (
  `WarehouseID` int(11) NOT NULL AUTO_INCREMENT,
  `WarehouseName` varchar(150) NOT NULL,
  `Location` varchar(150) DEFAULT NULL,
  `Description` longtext DEFAULT NULL,
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  PRIMARY KEY (`WarehouseID`),
  UNIQUE KEY `UX_warehousemasters_WarehouseName` (`WarehouseName`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `webseries`
--

DROP TABLE IF EXISTS `webseries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `webseries` (
  `SeriesID` int(11) NOT NULL AUTO_INCREMENT,
  `SeriesKey` varchar(50) NOT NULL,
  `SeriesName` varchar(100) NOT NULL,
  `Prefix` varchar(30) NOT NULL,
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  PRIMARY KEY (`SeriesID`),
  KEY `IX_webseries_SeriesKey` (`SeriesKey`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `webusers`
--

DROP TABLE IF EXISTS `webusers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `webusers` (
  `UserID` int(11) NOT NULL AUTO_INCREMENT,
  `UserName` varchar(100) NOT NULL,
  `DisplayName` varchar(150) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `PasswordHash` varchar(300) NOT NULL,
  `Role` varchar(30) NOT NULL,
  `Modules` longtext DEFAULT NULL,
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  `MustChangePassword` varchar(10) NOT NULL DEFAULT '0',
  PRIMARY KEY (`UserID`),
  UNIQUE KEY `UX_webusers_UserName` (`UserName`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `workstationmasters`
--

DROP TABLE IF EXISTS `workstationmasters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `workstationmasters` (
  `WorkstationID` int(11) NOT NULL AUTO_INCREMENT,
  `WorkstationName` varchar(150) NOT NULL,
  `Description` longtext DEFAULT NULL,
  `IsActive` varchar(10) NOT NULL DEFAULT '1',
  PRIMARY KEY (`WorkstationID`),
  UNIQUE KEY `UX_workstationmasters_WorkstationName` (`WorkstationName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-06 20:47:37
