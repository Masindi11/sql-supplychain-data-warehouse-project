/*
===============================================================================================
Stored procedure: 
This stored procedure loads data into the 'bronze' schema from external csv files.
It performs the following actions:
  -Truncates the bronze tables before loading data.
  -Uses the bronze tables before loading data.
  -Uses the BULK INSERT command to load data from csv files to bronze tables.

Parameters:
None.
This stored procedure does not accept any parameters or return any values.

Usage Example:
  EXEC bronze.load_bronze;
==================================================================================================
*/


EXEC bronze.load_bronze

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME;
    DECLARE @batch_start_time DATETIME, @batch_end_time DATETIME;
BEGIN TRY
PRINT '=====================================================================';
PRINT 'Loading Bronze Layer';
PRINT '=====================================================================';

PRINT '----------------------------------------------------------------------';
PRINT 'Loading Supply chain Table';
PRINT '----------------------------------------------------------------------';

SET @batch_start_time = GETDATE();
PRINT '>> Truncating Table: bronze.supply_chain_data'
   TRUNCATE TABLE bronze.supply_chain_data;

PRINT '>> Inserting Data into: bronze.supply_chain_data'
   BULK INSERT bronze.supply_chain_data
   FROM "C:\Users\masin\Downloads\archive\DataCoSupplyChainDataset.csv"
   WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
);
SET @start_time = GETDATE();
PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
PRINT '>> --------------';

PRINT '----------------------------------------------------------------------';
PRINT 'Loading access_logs Table';
PRINT '----------------------------------------------------------------------';


SET @start_time = GETDATE();
PRINT '>> Truncating Table: bronze.access_logs';
TRUNCATE TABLE bronze.access_logs;

PRINT '>> Inserting Data into: bronze.access_logs';
    BULK INSERT bronze.access_logs
    FROM "C:\Users\masin\Downloads\archive\tokenized_access_logs.csv"
    WITH (
   FIRSTROW = 2,
   FIELDTERMINATOR = ',',
   TABLOCK
);
SET @end_time = GETDATE();
PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
PRINT '>> ----------------'

SET @batch_end_time = GETDATE();
PRINT '============================================'
PRINT 'Load Bronze Layer is completed';
PRINT '  --Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + 'seconds';
PRINT '==========================================='

END TRY
BEGIN CATCH 
PRINT '============================================================'
PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER'
PRINT 'ERROR Message' + ERROR_MESSAGE();
PRINT 'ERROR Message' + CAST(ERROR_NUMBER() AS NVARCHAR);
PRINT 'ERROR State:' + CAST (ERROR_STATE() AS NVARCHAR);
PRINT '============================================================'
END CATCH
END



