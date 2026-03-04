	
	IF(OBJECT_ID('dbo.usp_Import_PatientData') IS NOT NULL)
		DROP PROCEDURE dbo.usp_Import_PatientData
	GO
	
	CREATE PROCEDURE dbo.usp_Import_PatientData (@HeaderId Int)
	AS
	BEGIN
	
	/*
		DECLARE @HeaderId Int
		SET @HeaderId = 2
		EXEC dbo.usp_Import_PatientData @HeaderId

		SELECT * FROM dbo.Staging_ImportFileHeader
		SELECT TOP 100 * FROM dbo.Staging_ImportFileData

		SELECT COUNT(1) FROM dbo.Staging_ImportFileData -- 1752936
		DROP TABLE dbo.Staging_ImportFileData
		DROP TABLE dbo.Staging_ImportFileHeader

		TRUNCATE TABLE dbo.Staging_ImportFileData
		TRUNCATE TABLE dbo.Staging_ImportFileHeader
	*/




	DECLARE @FileHeaderId INT = @HeaderId

	TRUNCATE TABLE Staging_TempResults;

	 ;WITH HeaderCTE
		AS
		(
			SELECT Id AS FileHeaderId 
					, FileName
					, [value] AS ColumnNames 
					, ROW_NUMBER() OVER( ORDER BY Id) AS HeaderRowId
				FROM dbo.Staging_ImportFileHeader 
			CROSS APPLY string_split(ImportHeader,'|')
			WHERE Id = @FileHeaderId
			
		),
		DataCET
		AS
		(
			SELECT Id AS DataRowId,FileHeaderId 
				, [value] AS DataItem
				, ROW_NUMBER() OVER(PARTITION BY Id ORDER BY Id) AS DataItemId
				FROM dbo.Staging_ImportFileData
				CROSS APPLY string_split(ImportData,'|')
				WHERE FileHeaderId = @FileHeaderId
		),
		FinalResult
		AS
		(
			SELECT H.HeaderRowId,ColumnNames,DataItem,DataRowId,D.DataItemId 
			FROM HeaderCTE H
			INNER JOIN DataCET D
			ON H.FileHeaderId = D.FileHeaderId
			AND H.HeaderRowId = D.DataItemId
			
		)
		

		INSERT INTO [dbo].[Staging_TempResults] ([HeaderRowId],[ColumnNames],[DataItem],DataRowId,DataItemId)
		SELECT [HeaderRowId],[ColumnNames],[DataItem],DataRowId,DataItemId FROM FinalResult ORDER BY DataRowId,DataItemId,HeaderRowId


		/*****************************************************************/

		DECLARE @PivotColumnList NVARCHAR(MAX) = '', @SQLStatement NVARCHAR(MAX) = ''
		SELECT @PivotColumnList ='[' + REPLACE(ImportHeader,'|','],[') + ']' FROM dbo.Staging_ImportFileHeader WHERE Id = @FileHeaderId 		
		--SELECT @PivotColumnList

		
		SET @SQLStatement = 'SELECT DataRowId,'+ @PivotColumnList +' 
		  FROM
			 (
				SELECT DataRowId,ColumnNames,DataItem 
				  FROM [dbo].[Staging_TempResults]				  

			) AS T
			PIVOT 
			(
				MAX(DataItem)
				FOR ColumnNames IN ('+ @PivotColumnList +')
			) AS P'

			EXEC(@SQLStatement)
				
	END