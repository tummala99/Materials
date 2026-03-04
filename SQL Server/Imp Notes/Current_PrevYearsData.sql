DECLARE @A DECIMAL(3,0), @B DECIMAL(18,0),@F FLOAT
    SET @A = 3
    SET @B = 3
    SET @F = 3
SELECT 1/@A*3.0, 1/@B*3.0,1/@F*3.0
SELECT 1/@A*3  , 1/@B*3  ,1/@F*3


DECLARE @Dec Decimal(18,2),@Flt Float(18)
SET @Dec = 3.1234567
SET @Flt = 3.1234567
SELECT  @Dec,@Flt


Sp_monitor
Master.dbo.sysprocesses
DBCC OPENTRAN
--SELECT * FROM dbo.Employees
--SELECT * FROM dbo.Employees_V2

--SELECT * FROM dbo.tbl_sales

--CREATE PROCEDURE dbo.GetEmployees (@EmpName VARCHAR(255))
--AS
--/*
--	DECLARE @EmpName VARCHAR(255)
--	SET @EmpName = 'Kishan'
--	EXEC dbo.GetEmployees @EmpName
--*/
--BEGIN
--	SELECT * FROM dbo.tbl_sales WHERE EmpName = @EmpName
--END


--CREATE TABLE #testA (Col1 INT,Col2 INT)

--INSERT INTO #testA (Col1,Col2)
--VALUES (1,1),(1,1),(2,3),(3,1)

--SELECT * FROM #testA

--	SELECT A.* FROM #testA A
--	 INNER JOIN #testA B
--	    ON A.Col1 = B.Col2


	IF(OBJECT_ID('tempdb..#Sales') IS NOT NULL)
		DROP TABLE #Sales
		
	CREATE TABLE #Sales (DateKey INT, Amount decimal(18,2))
	
	INSERT INTO #Sales (DateKey,Amount)
	
	VALUES (201701,250)
		 , (201702,450)
		 , (201703,150)
		 , (201704,750)
		 , (201705,350)		 
		 , (201802,2500)
		 , (201803,1500)
		 , (201804,700)
		 , (201805,150)
		 
		 
	SELECT DateName(mm,CAST(CAST(A.DateKey AS VARCHAR(10)) + '01' AS DATE)) AS [MonthName], A.Amount AS Current_Year_Total,B.Amount AS Prev_Year_Total
	  FROM #Sales A
	 INNER JOIN #Sales B
	    ON LEFT(A.DateKey,4) = LEFT(B.DateKey,4) +1 
	   AND RIGHT(A.DateKey,2) = RIGHT(B.DateKey,2)  
	 WHERE LEFT(A.DateKey,4) = 2018		 
			 
		 
	SELECT CAST(CAST(DateKey AS VARCHAR(10)) + '01' AS DATE) AS DateKey,Amount INTO #SalesTemp FROM #Sales		 
	
	
	
	
	SELECT * FROM #SalesTemp
	SELECT DateName(mm,A.DateKey) AS [MonthName], A.Amount AS Current_Year_Total,B.Amount AS Prev_Year_Total 
	  FROM #SalesTemp A
	  LEFT JOIN  #SalesTemp B
	    ON Year(A.DateKey) = Year(B.DateKey) + 1
	   AND Month(A.DateKey) = Month(B.DateKey)
	 WHERE Year(A.DateKey) = 2018   
	 
	 /****************************************************/
	 
	 DECLARE @CYBeginDate datetime, @CYEndDate datetime, @LYBeginDate datetime, @LYEndDate datetime

	select @CYBeginDate = dateadd(year, datepart(year, getdate()) - 1900, '1900-04-01')
	select @CYEndDate = dateadd(day, -1, dateadd(month, 12, @CYBeginDate))
	select @LYBeginDate = dateadd(year, -1, @CYBeginDate)
	select @LYEndDate = dateadd(year, -1, @CYEndDate)

	SELECT @CYBeginDate AS 'CurrentYearBeginDate', @CYEndDate   AS 'CurrentYearEndDate', 
	@LYBeginDate AS 'LastYearBeginDate', @LYEndDate   AS 'LastYearEndDate'  
	
	
	SELECT MONTH(DateKey),CASE WHEN DateKey BETWEEN  @CYBeginDate AND @CYEndDate THEN SUM(Amount) ELSE 0 END AS CurrentYrAmount
		 , CASE WHEN DateKey BETWEEN  @LYBeginDate AND @LYEndDate THEN SUM(Amount) ELSE 0 END AS LastYrAmount
	  FROM #SalesTemp
	  GROUP BY MONTH(DateKey)
	 
	 
	 
	 /****************************************************/
	 
	 
	DECLARE @CYBeginDate VARCHAR(10)
DECLARE @CYEndDate   VARCHAR(10)
DECLARE @LYBeginDate VARCHAR(10)
DECLARE @LYEndDate   VARCHAR(10)

DECLARE @CYDate DATETIME
DECLARE @LYDate DATETIME
SET @CYDate = GETDATE()
--Test Data
--SET @CYDate = '04/01/2010' 
SET @LYDate = DATEADD(YYYY,-1,@CYDate)


SELECT @CYBeginDate = CONVERT(VARCHAR(2),DATEPART(DD,@CYDate)) + '/' + 
                      CONVERT(VARCHAR(2),DATEPART(MM,@CYDate)) + '/' +
                      CONVERT(VARCHAR(4),DATEPART(YYYY,@CYDate)),
       @CYEndDate   = CONVERT(VARCHAR(2),DATEPART(DD,DATEADD(DD,-1,@CYDate))) + '/' + 
                      CONVERT(VARCHAR(2),DATEPART(MM,DATEADD(DD,-1,@CYDate))) + '/' +
                      CONVERT(VARCHAR(4),DATEPART(YYYY,DATEADD(DD,-1,@CYDate))),
       @LYBeginDate = CONVERT(VARCHAR(2),DATEPART(DD,@LYDate)) + '/' + 
                      CONVERT(VARCHAR(2),DATEPART(MM,@LYDate)) + '/' +
                      CONVERT(VARCHAR(4),DATEPART(YYYY,@LYDate)),
       @LYEndDate   = CONVERT(VARCHAR(2),DATEPART(DD,DATEADD(DD,-1,@LYDate))) + '/' + 
                      CONVERT(VARCHAR(2),DATEPART(MM,DATEADD(DD,-1,@LYDate))) + '/' +
                      CONVERT(VARCHAR(4),DATEPART(YYYY,DATEADD(DD,-1,@LYDate)))                      

SELECT @CYBeginDate AS 'CurrentYearBeginDate', 
       @CYEndDate   AS 'CurrentYearEndDate', 
       @LYBeginDate AS 'LastYearBeginDate',
       @LYEndDate   AS 'LastYearEndDate'
       
       
---------------------------------------------------
DECLARE @CYBeginDate VARCHAR(10)
DECLARE @CYEndDate   VARCHAR(10)
DECLARE @LYBeginDate VARCHAR(10)
DECLARE @LYEndDate   VARCHAR(10)

DECLARE @CYDate DATETIME
DECLARE @LYDate DATETIME
SET @CYDate = GETDATE()
--Test Data
SET @CYDate = (Select Case When MONTH(GETDATE()) between 1 and 3 Then '01/04/' +  convert(varchar,year(getdate())-1) else '04/01/'+ 
               convert(varchar,year(getdate())) end) 
SET @LYDate = DATEADD(YYYY,-1,@CYDate)


SELECT @CYBeginDate = CONVERT(VARCHAR(2),DATEPART(DD,@CYDate)) + '/' + 
                      CONVERT(VARCHAR(2),DATEPART(MM,@CYDate)) + '/' +
                      CONVERT(VARCHAR(4),DATEPART(YYYY,@CYDate)),
       @CYEndDate   = CONVERT(VARCHAR(2),DATEPART(DD,DATEADD(DD,-1,@CYDate))) + '/' + 
                      CONVERT(VARCHAR(2),DATEPART(MM,DATEADD(DD,-1,@CYDate))) + '/' +
                      CONVERT(VARCHAR(4),DATEPART(YYYY,DATEADD(YYYY,+1,@CYDate))),
       @LYBeginDate = CONVERT(VARCHAR(2),DATEPART(DD,@LYDate)) + '/' + 
                      CONVERT(VARCHAR(2),DATEPART(MM,@LYDate)) + '/' +
                      CONVERT(VARCHAR(4),DATEPART(YYYY,@LYDate)),
       @LYEndDate   = CONVERT(VARCHAR(2),DATEPART(DD,DATEADD(DD,-1,@LYDate))) + '/' + 
                      CONVERT(VARCHAR(2),DATEPART(MM,DATEADD(DD,-1,@LYDate))) + '/' +
                      CONVERT(VARCHAR(4),DATEPART(YYYY,DATEADD(YYYY,+1,@LYDate)))   
-----------------------------------------------------
DECLARE @CYBeginDate datetime, @CYEndDate datetime, @LYBeginDate datetime, @LYEndDate datetime

select @CYBeginDate = dateadd(year, datepart(year, getdate()) - 1900, '1900-04-01')
select @CYEndDate = dateadd(day, -1, dateadd(month, 12, @CYBeginDate))
select @LYBeginDate = dateadd(year, -1, @CYBeginDate)
select @LYEndDate = dateadd(year, -1, @CYEndDate)

SELECT @CYBeginDate AS 'CurrentYearBeginDate', @CYEndDate   AS 'CurrentYearEndDate', 
@LYBeginDate AS 'LastYearBeginDate', @LYEndDate   AS 'LastYearEndDate'       

	SELECT datepart(year, getdate())
		 , datepart(year, getdate()) - 1900
	     ,dateadd(year, datepart(year, getdate()) - 1900, '1900-04-01')
	     ,dateadd(year, 2017 - 1900, '1900-04-01')
	     