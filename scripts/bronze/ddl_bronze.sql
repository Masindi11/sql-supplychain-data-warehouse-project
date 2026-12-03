/*
============================================================================================================
DDL Script: Create Bronze Tables
=============================================================================================================
Script Purpose:
The script creates tables in the 'bronze' schema, dropping existing tables if they already exist.
Run this script to re-define the DDL structure of 'bronze' Tables 
==============================================================================================================
*/

IF OBJECT_ID('bronze.supply_chain_data', 'U') IS NOT NULL
DROP TABLE bronze.supply_chain_data;

GO

CREATE TABLE bronze.supply_chain_data (
Type NVARCHAR(50),
Days_for_shipping_real INT,
Days_for_shipment_scheduled INT,
Benefit_per_order DECIMAL(18,2),
Sales_per_customer DECIMAL(18,2),
Delivery_Status NVARCHAR(50),
Late_delivery_risk INT,
Category_Id INT,
Category_Name NVARCHAR(100),
Customer_City NVARCHAR(100),
Customer_Country NVARCHAR(100),
Customer_Email NVARCHAR(255),
Customer_Fname NVARCHAR(100),
Customer_Id INT,
Customer_Lname NVARCHAR(100),
Customer_Password NVARCHAR(255),
Customer_Segment NVARCHAR(50),
Customer_State NVARCHAR(100),
Customer_Street NVARCHAR(255),
Customer_Zipcode NVARCHAR(20),
Department_Id INT,
Department_Name NVARCHAR(100),
Latitude DECIMAL(10,7),
Longitude DECIMAL(10,7),
Market NVARCHAR(50),
Order_City NVARCHAR(100),
Order_Country NVARCHAR(100),
Order_Customer_Id INT,
order_date_DateOrders DATETIME,
Order_Id INT,
Order_Item_Cardprod_Id INT,
Order_Item_Discount DECIMAL(18,2),
Order_Item_Discount_Rate DECIMAL(10,4),
Order_Item_Id INT,
Order_Item_Product_Price DECIMAL(18,2),
Order_Item_Profit_Ratio DECIMAL(10,4),
Order_Item_Quantity INT,
Sales DECIMAL(18,2),
Order_Item_Total DECIMAL(18,2),
Order_Profit_Per_Order DECIMAL(18,2),
Order_Region NVARCHAR(100),
Order_State NVARCHAR(100),
Order_Status NVARCHAR(50),
Order_Zipcode NVARCHAR(20),
Product_Card_Id INT,
Product_Category_Id INT,
Product_Description NVARCHAR(MAX),
Product_Image NVARCHAR(500),
Product_Name NVARCHAR(255),
Product_Price DECIMAL(18,2),
Product_Status INT,
shipping_date_DateOrders DATETIME,
Shipping_Mode NVARCHAR(50),
);
GO

IF OBJECT_ID('bronze.access_logs', 'U') IS NOT NULL
DROP TABLE bronze.access_logs;

GO

CREATE TABLE bronze.access_logs (
    Product NVARCHAR(255),
    Category NVARCHAR(255),
    Date DATE,
    Month NVARCHAR(50),
    Hour INT,
    Department NVARCHAR(255),
    ip NVARCHAR(45),
    url NVARCHAR(MAX)
);
GO


