USE master;
GO

IF EXISTS (
    SELECT 1
    FROM sys.databases
    WHERE name = 'DataWarehouse'
)
BEGIN
    ALTER DATABASE DataWarehouse
    SET SINGLE_USER
    WITH ROLLBACK IMMEDIATE;

    DROP DATABASE DataWarehouse;
END;
GO

CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO


-- SELECT
   -- session_id,
    --command,
    -- status,
    -- percent_complete,
    -- estimated_completion_time / 1000 AS estimated_seconds_remaining
-- FROM sys.dm_exec_requests
-- WHERE command LIKE '%ROLLBACK%';