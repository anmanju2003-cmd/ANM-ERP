CREATE DATABASE IF NOT EXISTS `anm_erp_demo` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `anm_erp_demo`;
SET FOREIGN_KEY_CHECKS=0;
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

ALTER TABLE `webusers` ADD COLUMN IF NOT EXISTS `MustChangePassword` VARCHAR(10) NOT NULL DEFAULT '0';
INSERT INTO `webseries` (`SeriesKey`, `SeriesName`, `Prefix`, `IsActive`)
SELECT 'SubcontractDispatch', 'Subcontract Dispatch', 'SCD-', '1'
WHERE NOT EXISTS (
  SELECT 1 FROM `webseries` WHERE `SeriesKey` = 'SubcontractDispatch' AND `Prefix` = 'SCD-'
);
INSERT INTO `webseries` (`SeriesKey`, `SeriesName`, `Prefix`, `IsActive`)
SELECT 'SubcontractReceipt', 'Subcontract Receipt', 'SCR-', '1'
WHERE NOT EXISTS (
  SELECT 1 FROM `webseries` WHERE `SeriesKey` = 'SubcontractReceipt' AND `Prefix` = 'SCR-'
);
CREATE TABLE IF NOT EXISTS `subcontractdispatches` (
  `SubcontractDispatchID` INT NOT NULL AUTO_INCREMENT,
  `DispatchNo` VARCHAR(100) NOT NULL,
  `DispatchDate` VARCHAR(30) NULL,
  `ProductionOrderID` VARCHAR(50) NULL,
  `ProductionOrderNo` VARCHAR(100) NULL,
  `SupplierID` VARCHAR(50) NULL,
  `SupplierName` VARCHAR(250) NULL,
  `Status` VARCHAR(50) NOT NULL DEFAULT 'Draft',
  `Remarks` LONGTEXT NULL,
  PRIMARY KEY (`SubcontractDispatchID`),
  KEY `IX_subcontractdispatches_OrderID` (`ProductionOrderID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS `subcontractdispatchlines` (
  `SubcontractDispatchLineID` INT NOT NULL AUTO_INCREMENT,
  `SubcontractDispatchID` VARCHAR(50) NOT NULL,
  `ProductID` VARCHAR(100) NULL,
  `ProductName` VARCHAR(250) NULL,
  `Qty` VARCHAR(50) NULL,
  `Uom` VARCHAR(50) NULL,
  `Remarks` LONGTEXT NULL,
  PRIMARY KEY (`SubcontractDispatchLineID`),
  KEY `IX_subcontractdispatchlines_DispatchID` (`SubcontractDispatchID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS `subcontractreceipts` (
  `SubcontractReceiptID` INT NOT NULL AUTO_INCREMENT,
  `ReceiptNo` VARCHAR(100) NOT NULL,
  `ReceiptDate` VARCHAR(30) NULL,
  `SubcontractDispatchID` VARCHAR(50) NULL,
  `DispatchNo` VARCHAR(100) NULL,
  `ProductionOrderID` VARCHAR(50) NULL,
  `ProductionOrderNo` VARCHAR(100) NULL,
  `SupplierID` VARCHAR(50) NULL,
  `SupplierName` VARCHAR(250) NULL,
  `Status` VARCHAR(50) NOT NULL DEFAULT 'Draft',
  `Remarks` LONGTEXT NULL,
  PRIMARY KEY (`SubcontractReceiptID`),
  KEY `IX_subcontractreceipts_OrderID` (`ProductionOrderID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS `subcontractreceiptlines` (
  `SubcontractReceiptLineID` INT NOT NULL AUTO_INCREMENT,
  `SubcontractReceiptID` VARCHAR(50) NOT NULL,
  `ProductID` VARCHAR(100) NULL,
  `ProductName` VARCHAR(250) NULL,
  `Qty` VARCHAR(50) NULL,
  `Uom` VARCHAR(50) NULL,
  `Remarks` LONGTEXT NULL,
  PRIMARY KEY (`SubcontractReceiptLineID`),
  KEY `IX_subcontractreceiptlines_ReceiptID` (`SubcontractReceiptID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


SET FOREIGN_KEY_CHECKS=0;

INSERT INTO `webseries` (`SeriesID`, `SeriesKey`, `SeriesName`, `Prefix`, `IsActive`) VALUES
(1,'SalesOrder','Sales Order','SO-', '1'),
(2,'Invoice','Invoice','INV-', '1'),
(19,'SalesOrder','Export Sales Order','SOEXPORT-', '1'),
(20,'Invoice','Export Invoice','INVEXPORT-', '1'),
(21,'SalesOrder','Labour Sales Order','LSO-', '1'),
(22,'CustomerLabourGRN','Customer Labour GRN','LGRN-', '1'),
(3,'CustomerDC','Customer DC','DC-', '1'),
(4,'ProductionOrder','Production Order','PROD-', '1'),
(5,'FinishedGoodsReceipt','Finished Goods Receipt','FGR-', '1'),
(6,'BOM','BOM','BOM-', '1'),
(7,'Purchase','GRN','GRN-', '1'),
(8,'VendorRFQ','Vendor RFQ','RFQ-', '1'),
(9,'SupplierQuotation','Supplier Quotation','QUO-', '1'),
(10,'SupplierPO','Supplier PO','PO-', '1'),
(11,'MaterialRequest','Material Request','MREQ-', '1'),
(12,'MaterialIssue','Material Issue','MISS-', '1'),
(13,'MaterialReturn','Material Return','MRTN-', '1'),
(14,'PaymentReceipt','Payment Receipt','RCPT-', '1'),
(15,'JournalVoucher','Journal Voucher','JV-', '1'),
(16,'Product','Product','P-', '1'),
(17,'Customer','Customer','C-', '1'),
(18,'Supplier','Supplier','S-', '1');

INSERT INTO `company` (`CompanyID`, `CompanyName`, `Country`, `City`, `Addres`, `ContactNo`, `Email`, `TIN`, `ST`, `CIN`, `AccountingMode`, `ComplianceMode`) VALUES
('1','Demo Manufacturing Pvt Ltd','India','Bengaluru','Demo Industrial Area, Bengaluru','080-40000000','accounts@example.invalid','29ABCDE1234F1Z5','Karnataka','U31900KA2026PTC000001','Full ERP','Portal Upload');

INSERT INTO `printprofiles` (`ProfileID`, `ProfileName`, `CompanyName`, `Address`, `Phone`, `Email`, `GSTIN`, `StateName`, `StateCode`, `BankDetails`, `Terms`, `FooterText`, `IsDefault`, `IsActive`) VALUES
(1,'Demo Default','Demo Manufacturing Pvt Ltd','Demo Industrial Area, Bengaluru - 560001','080-40000000','accounts@example.invalid','29ABCDE1234F1Z5','Karnataka','29','Demo Bank, Current A/c 0000000000, IFSC DEMO0000001','Payment due within 30 days. Goods once sold are subject to standard warranty terms.','This is a demo print profile for ERP demonstration only.','1','1');

INSERT INTO `printtemplates` (`TemplateID`, `TemplateName`, `DocumentType`, `ProfileID`, `TitleText`, `CopyText`, `ShowLogo`, `ShowGST`, `ShowBank`, `ShowSignature`, `IsActive`) VALUES
(1,'Demo Tax Invoice','Invoice','1','TAX INVOICE','Original for Recipient','1','1','1','1','1'),
(2,'Demo Customer DC','Customer DC','1','DELIVERY CHALLAN','Customer Copy','1','1','0','1','1'),
(3,'Demo Work Order','Work Order','1','WORK ORDER','Internal Copy','1','0','0','1','1'),
(4,'Demo Supplier PO','Supplier PO','1','PURCHASE ORDER','Supplier Copy','1','1','0','1','1'),
(5,'Demo Export Invoice','Export Invoice','1','EXPORT INVOICE','Original for Recipient','1','0','1','1','1'),
(6,'Demo Labour Invoice','Labour Invoice','1','TAX INVOICE LABOUR','Original for Recipient','1','1','1','1','1'),
(7,'Demo Labour DC','Labour DC','1','DELIVERY CHALLAN','Customer Copy','1','1','0','1','1');

INSERT INTO `categories` (`CategoryID`, `CategoryName`) VALUES
('1','Process Item'),
('2','Raw Material');

INSERT INTO `subcategories` (`SubcategoryID`, `SubcategoryName`, `CategoryID`) VALUES
('1','Process Item','1'),
('2','Fabrication Raw Material','2'),
('3','Electrical Raw Material','2');

INSERT INTO `customers` (`CID`, `CustomerID`, `CustomerName`, `ContactNo`, `Addres`, `City`, `StateProvince`, `Country`, `Email`, `GSTTIN`, `ShippingAddress`, `CustomerType`, `ContactPerson`, `Pincode`) VALUES
('1','C-0001','Demo Customer Industries','9876543210','Plot 10, Demo Customer Park','Chennai','Tamil Nadu','India','purchase@democustomer.example','33ABCDE1234F1Z6','Plot 10, Demo Customer Park, Chennai','OEM','Mr. Demo Buyer','600001'),
('2','C-0002','Demo Automotive Components','9876543211','Plot 21, Auto Supplier Estate','Pune','Maharashtra','India','purchase@demoauto.example','27ABCDE1234F1Z7','Plot 21, Auto Supplier Estate, Pune','OEM','Ms. Demo Planner','411001'),
('3','C-0003','Demo Pump Works','9876543212','Unit 8, Industrial Layout','Coimbatore','Tamil Nadu','India','orders@demopump.example','33ABCDE1234F1Z8','Unit 8, Industrial Layout, Coimbatore','OEM','Mr. Demo Stores','641001'),
('4','C-0004','Demo Overseas Buyer LLC','0015550100','1200 Demo Trade Center','Dubai','Dubai','UAE','imports@demooverseas.example','','1200 Demo Trade Center, Dubai, UAE','Export','Mr. Export Buyer','000000');

INSERT INTO `suppliers` (`SubID`, `SupplierID`, `SubName`, `SubAddress`, `OrgOrCo`, `SubPhone`, `City`, `StateProvince`, `Email`, `GSTTIN`) VALUES
('1','S-0001','Demo Raw Material Supplier','Supplier Street, Peenya','Company','9988776655','Bengaluru','Karnataka','sales@demosupplier.example','29ABCDE9999F1Z9'),
('2','S-0002','Demo Electrical Supplier','Electrical Market Road','Company','9988776656','Bengaluru','Karnataka','sales@demoelectrical.example','29ABCDE9999F1ZA'),
('3','S-0003','Demo Packaging Supplier','Packing Industrial Area','Company','9988776657','Bengaluru','Karnataka','sales@demopack.example','29ABCDE9999F1ZB');

INSERT INTO `salesmen` (`SID`, `SalesmanID`, `SalesManName`, `ContactNo`, `City`, `Email`, `Commission`) VALUES
('1','SM-001','Demo Sales User','9000000001','Bengaluru','sales@example.com','0');

INSERT INTO `uommasters` (`UomID`, `UomName`, `Description`, `IsActive`) VALUES
(1,'Nos','Numbers','1'),
(2,'Set','Set','1');

INSERT INTO `warehousemasters` (`WarehouseID`, `WarehouseName`, `Location`, `Description`, `IsActive`) VALUES
(1,'Main Stores','Factory','Default stores location','1'),
(2,'Finished Goods','Factory','Finished goods warehouse','1');

INSERT INTO `workstationmasters` (`WorkstationID`, `WorkstationName`, `Description`, `IsActive`) VALUES
(1,'Fabrication','Demo fabrication workstation','1'),
(2,'Assembly','Demo assembly workstation','1'),
(3,'Final QC','Demo final QC workstation','1');

INSERT INTO `products` (`PID`, `ProductID`, `ProductName`, `SubcategoryID`, `CostPrice`, `SellingPrice`, `VAT`, `OpeningStock`, `HSN`, `ItemType`, `ItemGroup`, `Material`, `Specification`) VALUES
('1','DEM-FG-001','Demo Control Panel Assembly','1','5000','8500','18','0','8537','Finished Goods','Demo Panel','MS/Electrical','Demo finished product for complete ERP cycle'),
('2','DEM-RM-001','Demo Sheet Metal Enclosure','2','1200','0','18','0','7326','Raw Material','Fabrication','MS','Powder coated enclosure'),
('3','DEM-RM-002','Demo Wiring Harness','3','350','0','18','0','8544','Raw Material','Electrical','Copper/PVC','Pre-cut wiring harness'),
('4','DEM-RM-003','Demo Fastener Kit','2','100','0','18','0','7318','Raw Material','Hardware','Steel','Assorted fasteners'),
('5','DEM-FG-002','Demo Sensor Module','1','900','1800','18','0','9032','Finished Goods','Demo Electronics','Electronic','Demo finished product for secondary cycle'),
('6','DEM-RM-004','Demo Packing Carton','2','40','0','18','0','4819','Raw Material','Packing','Corrugated','Demo packing material'),
('7','DEM-LAB-001','Demo Machining Labour Service','1','0','2500','18','0','9988','Service','Labour','Service','Demo labour/process service item');

INSERT INTO `tempstocks` (`TEMPID`, `ProductID`, `Qty`) VALUES
('1','1','0'),
('2','2','49'),
('3','3','98'),
('4','4','196'),
('5','5','10'),
('6','6','100'),
('7','7','0');

INSERT INTO `productionoperationmasters` (`OperationID`, `OperationName`, `Workstation`, `EstimatedHours`, `IsActive`, `Remarks`) VALUES
(1,'Fabrication','Fabrication','2','1','Demo fabrication operation'),
(2,'Electrical Assembly','Assembly','3','1','Demo assembly operation'),
(3,'Final Inspection','Final QC','1','1','Demo inspection operation');

INSERT INTO `productionroutings` (`RoutingID`, `RoutingName`, `Description`, `IsActive`) VALUES
(1,'Demo Panel Routing','Fabrication, assembly, and final inspection','1');

INSERT INTO `productionroutingoperations` (`RoutingOperationID`, `RoutingID`, `StepNo`, `OperationID`, `OperationName`, `Workstation`, `EstimatedHours`) VALUES
(1,'1','1','1','Fabrication','Fabrication','2'),
(2,'1','2','2','Electrical Assembly','Assembly','3'),
(3,'1','3','3','Final Inspection','Final QC','1');

INSERT INTO `productionboms` (`BomID`, `BomNo`, `FinishedProductID`, `FinishedProductName`, `Uom`, `Qty`, `RoutingID`, `RoutingName`, `IsActive`, `Remarks`) VALUES
(1,'BOM-0001','1','Demo Control Panel Assembly','Nos','1','1','Demo Panel Routing','1','Demo BOM');

INSERT INTO `productionbomitems` (`BomItemID`, `BomID`, `RawProductID`, `RawProductName`, `RequiredQty`, `Uom`, `ScrapPercent`, `Remarks`) VALUES
(1,'1','2','Demo Sheet Metal Enclosure','1','Nos','0','Main enclosure'),
(2,'1','3','Demo Wiring Harness','2','Nos','0','Internal wiring'),
(3,'1','4','Demo Fastener Kit','4','Nos','0','Assembly hardware');

INSERT INTO `salesorders` (`SalesOrderID`, `SalesOrderNo`, `OrderDate`, `CustomerID`, `SalesManID`, `CustomerPoNo`, `CustomerPoDate`, `Status`, `TaxableValue`, `GSTPer`, `GSTAmt`, `GrandTotal`, `Currency`, `ExchangeRate`, `InrEquivalent`, `OrderType`, `Description`, `Remarks`, `CustomerDcNo`, `CustomerDcDate`) VALUES
(1,'SO-0001','2026-05-26','1','1','DEMO-PO-001','2026-05-26','Invoiced','8500','18','1530','10030','INR','1','10030','Sales Order','Demo sales order for one control panel','Complete-cycle demo record',NULL,NULL),
(2,'SO-0002','2026-06-01','2','1','DEMO-AUTO-PO-002','2026-06-01','Invoiced','3600','18','648','4248','INR','1','4248','Sales Order','Demo sales order for sensor modules','Second demo cycle with invoice',NULL,NULL),
(3,'SO-0003','2026-06-03','3','1','DEMO-PUMP-PO-003','2026-06-03','Draft','25500','18','4590','30090','INR','1','30090','Sales Order','Open demo sales order for planning practice','Third demo order kept open',NULL,NULL),
(4,'SOEXPORT-0001','2026-06-04','4','1','EXPORT-PO-001','2026-06-04','Invoiced','250','0','0','250','USD','83','20750','Sales Order','Export demo sales order in USD','Export demo record with zero GST',NULL,NULL),
(5,'LSO-0001','2026-06-06','1','1','LABOUR-PO-001','2026-06-06','Invoiced','5000','18','900','5900','INR','1','5900','Labour Order','Demo labour order with customer DC reference','Labour order demo record','CUST-DC-7788','2026-06-05');

INSERT INTO `salesorderlines` (`SalesOrderLineID`, `SalesOrderID`, `ProductID`, `ProductName`, `SellingPrice`, `Qty`, `Amount`, `GSTPer`, `GSTAmt`, `TotalAmount`, `DueDate`, `CommittedDate`, `Remarks`) VALUES
(1,'1','1','Demo Control Panel Assembly','8500','1','8500','18','1530','10030','2026-06-05','2026-06-04','Demo finished goods line'),
(2,'2','5','Demo Sensor Module','1800','2','3600','18','648','4248','2026-06-08','2026-06-07','Second demo finished goods line'),
(3,'3','1','Demo Control Panel Assembly','8500','3','25500','18','4590','30090','2026-06-15','2026-06-14','Open demo order line'),
(4,'4','5','Demo Sensor Module','125','2','250','0','0','250','2026-06-20','2026-06-18','Export demo line in USD'),
(5,'5','7','Demo Machining Labour Service','2500','2','5000','18','900','5900','2026-06-12','2026-06-11','Labour order service line');

INSERT INTO `vendorrfqs` (`RfqID`, `RfqNo`, `RfqDate`, `RequiredDate`, `ProductionOrderID`, `ProductionOrderNo`, `SupplierID`, `SupplierName`, `Status`, `RequestedBy`, `Remarks`) VALUES
(1,'RFQ-0001','2026-05-26','2026-05-30','1','PROD-0001','1','Demo Raw Material Supplier','Closed','Stores','Demo RFQ for raw material');

INSERT INTO `vendorrfqlines` (`RfqLineID`, `RfqID`, `ProductID`, `ProductName`, `RequiredQty`, `Uom`, `Remarks`) VALUES
(1,'1','2','Demo Sheet Metal Enclosure','50','Nos','Demo enquiry line'),
(2,'1','3','Demo Wiring Harness','100','Nos','Demo enquiry line'),
(3,'1','4','Demo Fastener Kit','200','Nos','Demo enquiry line');

INSERT INTO `supplierquotations` (`QuotationID`, `QuotationNo`, `QuotationDate`, `RfqID`, `RfqNo`, `ProductionOrderID`, `ProductionOrderNo`, `SupplierID`, `SupplierName`, `ValidUntil`, `DeliveryDate`, `PaymentTerms`, `Status`, `SubTotal`, `GSTPer`, `GSTAmt`, `GrandTotal`, `Remarks`) VALUES
(1,'QUO-0001','2026-05-26','1','RFQ-0001','1','PROD-0001','1','Demo Raw Material Supplier','2026-06-15','2026-05-28','30 Days','PO Sent','130000','18','23400','153400','Demo supplier quotation');

INSERT INTO `supplierquotationlines` (`QuotationLineID`, `QuotationID`, `ProductID`, `ProductName`, `Qty`, `Uom`, `Rate`, `Amount`, `Remarks`) VALUES
(1,'1','2','Demo Sheet Metal Enclosure','50','Nos','1200','60000','Demo quote'),
(2,'1','3','Demo Wiring Harness','100','Nos','350','35000','Demo quote'),
(3,'1','4','Demo Fastener Kit','200','Nos','175','35000','Demo quote');

INSERT INTO `supplierpos` (`SupplierPoID`, `SupplierPoNo`, `PoDate`, `QuotationID`, `QuotationNo`, `RfqID`, `RfqNo`, `ProductionOrderID`, `ProductionOrderNo`, `SupplierID`, `SupplierName`, `DeliveryDate`, `PaymentTerms`, `Status`, `SubTotal`, `GSTPer`, `GSTAmt`, `GrandTotal`, `Remarks`) VALUES
(1,'PO-0001','2026-05-26','1','QUO-0001','1','RFQ-0001','1','PROD-0001','1','Demo Raw Material Supplier','2026-05-28','30 Days','Received','130000','18','23400','153400','Demo supplier PO');

INSERT INTO `supplierpolines` (`SupplierPoLineID`, `SupplierPoID`, `ProductID`, `ProductName`, `Qty`, `ReceivedQty`, `PendingQty`, `Uom`, `Rate`, `Amount`, `Remarks`) VALUES
(1,'1','2','Demo Sheet Metal Enclosure','50','50','0','Nos','1200','60000','Demo PO line'),
(2,'1','3','Demo Wiring Harness','100','100','0','Nos','350','35000','Demo PO line'),
(3,'1','4','Demo Fastener Kit','200','200','0','Nos','175','35000','Demo PO line');

INSERT INTO `purchases` (`PurchaseID`, `PurchaseNo`, `PurchaseSeries`, `UsdRate`, `PurchaseDate`, `PurchaseType`, `SupplierID`, `SupplierPoID`, `SupplierPoNo`, `SubTotal`, `DiscountPer`, `DiscountAmt`, `GSTPer`, `GSTAmt`, `PreviousDue`, `FreightCharges`, `OtherCharges`, `GrandTotal`, `TotalPayment`, `PaymentDue`, `Remarks`, `InvNo`, `InvDate`, `Payment`, `PaymentDate`) VALUES
('1','GRN-0001','GRN-','1','2026-05-28','Material','1','1','PO-0001','130000','0','0','18','23400','0','0','0','153400','0','153400','Demo GRN posted for raw material','DEMO-SUP-INV-001','2026-05-28','',''),
('2','GRN-0002','GRN-','1','2026-06-01','Material','2',NULL,NULL,'9000','0','0','18','1620','0','0','0','10620','0','10620','Demo GRN for sensor modules','DEMO-ELEC-INV-002','2026-06-01','',''),
('3','GRN-0003','GRN-','1','2026-06-02','Material','3',NULL,NULL,'4000','0','0','18','720','0','0','0','4720','0','4720','Demo GRN for packing material','DEMO-PACK-INV-003','2026-06-02','','');

INSERT INTO `purchaselines` (`PurchaseJoinID`, `PurchaseID`, `ProductID`, `USDPrice`, `Price`, `Qty`, `TotalAmt`, `SupplierPoLineID`) VALUES
('1','1','2','0','1200','50','60000','1'),
('2','1','3','0','350','100','35000','2'),
('3','1','4','0','175','200','35000','3'),
('4','2','5','0','900','10','9000',NULL),
('5','3','6','0','40','100','4000',NULL);

INSERT INTO `materialrequests` (`RequestID`, `RequestNo`, `RequestDate`, `RequiredDate`, `Department`, `ProductionOrderID`, `Purpose`, `Status`, `RequestedBy`, `Remarks`) VALUES
(1,'MREQ-0001','2026-05-29','2026-05-29','PRODUCTION','1','Production material for PROD-0001','Issued','Demo Production','Demo material request'),
(2,'MREQ-0002','2026-06-02','2026-06-02','PRODUCTION','2','Production material for PROD-0002','Issued','Demo Production','Second demo material request');

INSERT INTO `materialrequestlines` (`RequestLineID`, `RequestID`, `ProductID`, `ProductName`, `RequestedQty`, `Uom`, `Remarks`) VALUES
(1,'1','2','Demo Sheet Metal Enclosure','1','Nos','Required for demo production'),
(2,'1','3','Demo Wiring Harness','2','Nos','Required for demo production'),
(3,'1','4','Demo Fastener Kit','4','Nos','Required for demo production'),
(4,'2','6','Demo Packing Carton','2','Nos','Required for second demo production');

INSERT INTO `materialissues` (`IssueID`, `IssueNo`, `IssueDate`, `RequestID`, `RequestNo`, `Department`, `Status`, `IssuedBy`, `ReceivedBy`, `Remarks`) VALUES
(1,'MISS-0001','2026-05-29','1','MREQ-0001','PRODUCTION','Submitted','Demo Stores','Demo Production','Demo material issue'),
(2,'MISS-0002','2026-06-02','2','MREQ-0002','PRODUCTION','Submitted','Demo Stores','Demo Production','Second demo material issue');

INSERT INTO `materialissuelines` (`IssueLineID`, `IssueID`, `RequestLineID`, `ProductID`, `ProductName`, `RequestedQty`, `IssueQty`, `Uom`, `Remarks`) VALUES
(1,'1','1','2','Demo Sheet Metal Enclosure','1','1','Nos','Issued for demo production'),
(2,'1','2','3','Demo Wiring Harness','2','2','Nos','Issued for demo production'),
(3,'1','3','4','Demo Fastener Kit','4','4','Nos','Issued for demo production'),
(4,'2','4','6','Demo Packing Carton','2','2','Nos','Issued for second demo production');

INSERT INTO `productionorders` (`ProductionOrderID`, `ProductionOrderNo`, `CustomerName`, `ProcessProductID`, `ProcessProductName`, `Qty`, `Status`, `StartDate`, `DueDate`, `Remarks`, `RoutingID`, `RoutingName`, `BomID`, `BomNo`, `ProductionType`, `WarehouseReceiptNo`, `WarehouseReceiptDate`, `WarehouseLocation`, `FinishedStockPosted`, `SalesOrderID`, `SalesOrderNo`, `CommittedDate`) VALUES
(1,'PROD-0001','Demo Customer Industries','1','Demo Control Panel Assembly','1','Completed','2026-05-29','2026-06-04','Demo production order completed','1','Demo Panel Routing','1','BOM-0001','In House','FGR-0001','2026-06-03','Finished Goods','1','1','SO-0001','2026-06-04'),
(2,'PROD-0002','Demo Automotive Components','5','Demo Sensor Module','2','Completed','2026-06-02','2026-06-07','Second demo production order completed','1','Demo Panel Routing',NULL,NULL,'In House','FGR-0002','2026-06-06','Finished Goods','1','2','SO-0002','2026-06-07'),
(3,'PROD-0003','Demo Pump Works','1','Demo Control Panel Assembly','3','Planned','2026-06-05','2026-06-14','Open demo production order for training','1','Demo Panel Routing','1','BOM-0001','Subcontract',NULL,NULL,NULL,'0','3','SO-0003','2026-06-14');

INSERT INTO `productionmaterials` (`ProductionMaterialID`, `ProductionOrderID`, `RawProductID`, `RawProductName`, `RequiredQty`, `Uom`, `Remarks`) VALUES
(1,'1','2','Demo Sheet Metal Enclosure','1','Nos','From demo BOM'),
(2,'1','3','Demo Wiring Harness','2','Nos','From demo BOM'),
(3,'1','4','Demo Fastener Kit','4','Nos','From demo BOM'),
(4,'2','6','Demo Packing Carton','2','Nos','Packing material for sensor module'),
(5,'3','2','Demo Sheet Metal Enclosure','3','Nos','Subcontract demo raw material'),
(6,'3','3','Demo Wiring Harness','6','Nos','Subcontract demo raw material'),
(7,'3','4','Demo Fastener Kit','12','Nos','Subcontract demo raw material');

INSERT INTO `productionoperations` (`ProductionOperationID`, `ProductionOrderID`, `StepNo`, `OperationName`, `Workstation`, `EstimatedHours`, `StartTime`, `EndTime`, `ActualHours`, `CompletedQty`, `AcceptedQty`, `RejectedQty`, `Status`, `Remarks`, `AttentionRequired`) VALUES
(1,'1','1','Fabrication','Fabrication','2','09:00','11:00','2','1','1','0','Completed','Demo fabrication complete','0'),
(2,'1','2','Electrical Assembly','Assembly','3','11:30','14:30','3','1','1','0','Completed','Demo assembly complete','0'),
(3,'1','3','Final Inspection','Final QC','1','15:00','16:00','1','1','1','0','Completed','Demo final inspection complete','0'),
(4,'2','1','Assembly','Assembly','2','10:00','12:00','2','2','2','0','Completed','Sensor module assembly complete','0'),
(5,'2','2','Testing','Testing','1','13:00','14:00','1','2','2','0','Completed','Sensor module testing complete','0'),
(6,'2','3','Packing','Packing','1','14:15','15:00','0.75','2','2','0','Completed','Sensor module packing complete','0'),
(7,'3','1','Subcontract Dispatch','Stores','0.5',NULL,NULL,NULL,'0','0','0','Planned','Material to be sent to subcontractor','0'),
(8,'3','2','Subcontract Processing','Vendor','8',NULL,NULL,NULL,'0','0','0','Planned','Subcontract processing pending','0'),
(9,'3','3','Receipt Inspection','Quality','1',NULL,NULL,NULL,'0','0','0','Planned','Inspect received subcontract material','0');

INSERT INTO `customerdcs` (`CustomerDcID`, `CustomerDcNo`, `DcDate`, `SalesOrderID`, `SalesOrderNo`, `ProductionOrderID`, `ProductionOrderNo`, `CustomerID`, `CustomerName`, `CustomerPoNo`, `CustomerPoDate`, `DispatchFrom`, `VehicleNo`, `Transporter`, `Status`, `Remarks`) VALUES
(1,'DC-0001','2026-06-04','1','SO-0001','1','PROD-0001','1','Demo Customer Industries','DEMO-PO-001','2026-05-26','Factory','KA01AB1234','Demo Transport','Submitted','Demo dispatch challan'),
(2,'DC-0002','2026-06-07','2','SO-0002','2','PROD-0002','2','Demo Automotive Components','DEMO-AUTO-PO-002','2026-06-01','Factory','KA02CD5678','Demo Transport','Submitted','Second demo dispatch challan');

INSERT INTO `customerdclines` (`CustomerDcLineID`, `CustomerDcID`, `ProductID`, `ProductName`, `Qty`, `Uom`, `Remarks`) VALUES
(1,'1','1','Demo Control Panel Assembly','1','Nos','Demo dispatch line'),
(2,'2','5','Demo Sensor Module','2','Nos','Second demo dispatch line');

INSERT INTO `invoices` (`InvoiceID`, `InvoiceNo`, `InvoiceDate`, `CustomerID`, `SalesManID`, `GrandTotal`, `TotalPaid`, `Balance`, `Remarks`, `Description`, `Invoice1`, `Invoice2`, `Invoice3`, `Invoice1T`, `Invoice2T`, `Invoice3T`, `WO1`, `WO2`, `WOTotal`, `Status`, `CustomerPoNo`, `CustomerPoDate`, `CustomerDcID`, `CustomerDcNo`, `Currency`, `ExchangeRate`, `InrEquivalent`, `SalesOrderID`, `SalesOrderNo`) VALUES
('1','INV-0001','2026-06-05','1','1','10030','0','10030','Demo tax invoice','Demo invoice for completed cycle','10030','0','0','0','0','0','8500','18','10030','Open','DEMO-PO-001','2026-05-26','1','DC-0001','INR','1','10030','1','SO-0001'),
('2','INV-0002','2026-06-08','2','1','4248','0','4248','Second demo tax invoice','Demo invoice for sensor module cycle','4248','0','0','0','0','0','3600','18','4248','Open','DEMO-AUTO-PO-002','2026-06-01','2','DC-0002','INR','1','4248','2','SO-0002'),
('3','INVEXPORT-0001','2026-06-10','4','1','250','0','250','Demo export invoice','Demo export invoice in USD','250','0','0','0','0','0','250','0','250','Open','EXPORT-PO-001','2026-06-04',NULL,NULL,'USD','83','20750','4','SOEXPORT-0001'),
('4','INV-0003','2026-06-12','1','1','5900','0','5900','Demo labour invoice','Demo labour invoice for customer supplied material','5900','0','0','0','0','0','5000','18','5900','Open','LABOUR-PO-001','2026-06-06',NULL,'CUST-DC-7788','INR','1','5900','5','LSO-0001');

INSERT INTO `invoicelines` (`JoinID`, `InvoiceID`, `ProductID`, `CostPrice`, `SellingPrice`, `Margin`, `Qty`, `Amount`, `DiscountPer`, `DiscountAmt`, `VATPer`, `VATAmt`, `TotalAmount`, `ProductName`) VALUES
('1','1','1','5000','8500','3500','1','8500','0','0','18','1530','10030','Demo Control Panel Assembly'),
('2','2','5','900','1800','900','2','3600','0','0','18','648','4248','Demo Sensor Module'),
('3','3','5','900','125','0','2','250','0','0','0','0','250','Demo Sensor Module'),
('4','4','7','0','2500','2500','2','5000','0','0','18','900','5900','Demo Machining Labour Service');

INSERT INTO `ledgerentries` (`LedgerEntryID`, `EntryDate`, `PartyType`, `PartyID`, `PartyName`, `ReferenceType`, `ReferenceID`, `ReferenceNo`, `Debit`, `Credit`, `Remarks`) VALUES
(1,'2026-05-28','Supplier','1','Demo Raw Material Supplier','GRN','1','GRN-0001','0','153400','Demo GRN ledger'),
(2,'2026-06-05','Customer','1','Demo Customer Industries','Invoice','1','INV-0001','10030','0','Demo invoice ledger'),
(3,'2026-06-01','Supplier','2','Demo Electrical Supplier','GRN','2','GRN-0002','0','10620','Second demo GRN ledger'),
(4,'2026-06-02','Supplier','3','Demo Packaging Supplier','GRN','3','GRN-0003','0','4720','Third demo GRN ledger'),
(5,'2026-06-08','Customer','2','Demo Automotive Components','Invoice','2','INV-0002','4248','0','Second demo invoice ledger'),
(6,'2026-06-10','Customer','4','Demo Overseas Buyer LLC','Invoice','3','INVEXPORT-0001','20750','0','Demo export invoice ledger in INR equivalent'),
(7,'2026-06-12','Customer','1','Demo Customer Industries','Invoice','4','INV-0003','5900','0','Demo labour invoice ledger');

INSERT INTO `stockledger` (`StockLedgerID`, `PostingDate`, `MovementType`, `DocumentType`, `DocumentID`, `DocumentNo`, `ProductID`, `ProductName`, `QtyIn`, `QtyOut`, `Remarks`) VALUES
(1,'2026-05-28','Inward','GRN','1','GRN-0001','2','Demo Sheet Metal Enclosure','50','0','Demo raw material inward'),
(2,'2026-05-28','Inward','GRN','1','GRN-0001','3','Demo Wiring Harness','100','0','Demo raw material inward'),
(3,'2026-05-28','Inward','GRN','1','GRN-0001','4','Demo Fastener Kit','200','0','Demo raw material inward'),
(4,'2026-05-29','Outward','Material Issue','1','MISS-0001','2','Demo Sheet Metal Enclosure','0','1','Demo raw material issued for production'),
(5,'2026-05-29','Outward','Material Issue','1','MISS-0001','3','Demo Wiring Harness','0','2','Demo raw material issued for production'),
(6,'2026-05-29','Outward','Material Issue','1','MISS-0001','4','Demo Fastener Kit','0','4','Demo raw material issued for production'),
(7,'2026-06-03','Inward','Finished Goods Receipt','1','FGR-0001','1','Demo Control Panel Assembly','1','0','Demo finished goods receipt'),
(8,'2026-06-04','Outward','Customer DC','1','DC-0001','1','Demo Control Panel Assembly','0','1','Demo dispatch outward'),
(9,'2026-06-01','Inward','GRN','2','GRN-0002','5','Demo Sensor Module','10','0','Second demo stock inward'),
(10,'2026-06-02','Inward','GRN','3','GRN-0003','6','Demo Packing Carton','100','0','Third demo stock inward'),
(11,'2026-06-06','Inward','Finished Goods Receipt','2','FGR-0002','5','Demo Sensor Module','2','0','Second demo finished goods receipt'),
(12,'2026-06-07','Outward','Customer DC','2','DC-0002','5','Demo Sensor Module','0','2','Second demo dispatch outward');

SET FOREIGN_KEY_CHECKS=1;

SET FOREIGN_KEY_CHECKS=1;

-- ANM-ERP open-source demo branding.
UPDATE `company` SET
  `CompanyName` = 'ANM-ERP Demo Manufacturing',
  `Addres` = 'Demo Industrial Area, Bengaluru',
  `ContactNo` = '080-40000000',
  `Email` = 'accounts@example.invalid',
  `TIN` = '29ABCDE1234F1Z5',
  `CIN` = 'U31900KA2026PTC000001'
WHERE `CompanyID` = '1';

UPDATE `printprofiles` SET
  `ProfileName` = 'ANM Demo Default',
  `CompanyName` = 'ANM-ERP Demo Manufacturing',
  `LogoPath` = NULL,
  `Address` = 'Demo Industrial Area, Bengaluru - 560001',
  `Phone` = '080-40000000',
  `Email` = 'accounts@example.invalid',
  `FooterText` = 'ANM-ERP open-source demo print profile. Replace with customer letterhead before production use.'
WHERE `ProfileID` = '1';

UPDATE `printtemplates` SET `ShowLogo` = '0';

-- ANM-ERP demo user.
INSERT INTO `webusers` (`UserName`, `DisplayName`, `Email`, `PasswordHash`, `Role`, `Modules`, `IsActive`, `MustChangePassword`)
VALUES ('admin', 'Administrator', NULL, '19B1OHlaepcgmVrfRMCuvA==:GrcQZm8jQy+Od0NssPvrCNDJZ1NeWatcNGmw8mpZVEw=', 'Admin', 'Sales,Purchase,Inventory,Stores,Production,Planning,Quality,Masters,Reports,Accounts', '1', '0')
ON DUPLICATE KEY UPDATE
  `PasswordHash` = '19B1OHlaepcgmVrfRMCuvA==:GrcQZm8jQy+Od0NssPvrCNDJZ1NeWatcNGmw8mpZVEw=',
  `Role` = 'Admin',
  `Modules` = 'Sales,Purchase,Inventory,Stores,Production,Planning,Quality,Masters,Reports,Accounts',
  `IsActive` = '1',
  `MustChangePassword` = '0';
