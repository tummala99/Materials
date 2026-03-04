	----SELECT @@SERVERNAME
----SELECT @@SERVICENAME
----SELECT @@VERSION

----SELECT * FROM [dbo].[tbl_Employee] FOR JSON 

--	--DROP TABLE [dbo].[Users]

--	CREATE TABLE [dbo].[Users]
--    (
--      [UserID] [INT] NOT NULL ,
--      [UserName] [VARCHAR](50) NOT NULL ,
--      [UserPassword] [VARCHAR](50) NOT NULL ,
--	  CONSTRAINT PK_UserID
--      PRIMARY KEY CLUSTERED ( [UserID] )
--    )
--	GO

--	ALTER TABLE dbo.Users DROP CONSTRAINT PK_UserID
--	go

--	CREATE CLUSTERED INDEX IX_UserName ON [dbo].[Users] (UserName)

--	ALTER TABLE dbo.Users ADD CONSTRAINT PK_UserID
--		PRIMARY KEY NONCLUSTERED (UserID)

	CREATE TABLE [dbo].[Test]
    (
      [UserID] [INT] NOT NULL ,
      [UserName] [VARCHAR](50) NOT NULL       
    )
	GO

	SELECT * FROM [Test]

	CREATE CLUSTERED INDEX IX_UserName ON [dbo].[Test] (UserName)
	CREATE NONCLUSTERED INDEX IX_UserName ON [dbo].[Test] (UserName)
	DROP INDEX IX_UserName ON [dbo].[Test] 


	Sp_monitor--: Snapshot of SQL Server statistics
	Sp_who--: Snapshot of SQL Server processes
	SELECT * FROM Master.dbo.sysprocesses--: System table storing the SQL Server process-related information
	DBCC OPENTRAN--:Open transactions internal to SQL Server
	DBCC INPUTBUFFER--: Last set of statements sent by the client machine to SQL Server

	SELECT DATEDIFF(MILLISECOND,GETDATE()-100, GETDATE())
	SELECT DATEDIFF_BIG(MILLISECOND,GETDATE()-100, GETDATE())

	 SELECT GETDATE() [Current Time]
UNION ALL
SELECT CONVERT(datetimeoffset, GETDATE()) AT TIME ZONE 'Central European Standard Time'
UNION ALL
SELECT CONVERT(datetimeoffset, GETDATE()) AT TIME ZONE 'Pacific Standard Time'