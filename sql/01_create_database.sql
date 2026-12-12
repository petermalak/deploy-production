-- Do not create a new database for this deployment.
-- Connect SQL Server Management Studio to the existing production database,
-- then run 02_add_missing_tables.sql and 03_aac_egypt_mother_data.sql.
-- Existing tables are not recreated, and existing rows are not inserted again.

PRINT N'Use the existing production database. No new database is created by this script.';
GO
