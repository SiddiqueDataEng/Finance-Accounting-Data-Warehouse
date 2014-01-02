/*
 * Finance Accounting Data Warehouse
 * Project #32 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSIS
 * Created: 2012
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'FinanceDW')
BEGIN
    ALTER DATABASE FinanceDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE FinanceDW;
END
GO

CREATE DATABASE FinanceDW
ON PRIMARY
(
    NAME = 'FinanceDW_Data',
    FILENAME = 'C:\SQLData\FinanceDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'FinanceDW_Log',
    FILENAME = 'C:\SQLData\FinanceDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE FinanceDW SET RECOVERY SIMPLE;
ALTER DATABASE FinanceDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE FinanceDW;
GO

PRINT 'Database FinanceDW created successfully';
PRINT 'Project: Finance Accounting Data Warehouse';
PRINT 'Description: Financial performance reporting enablement';
GO
