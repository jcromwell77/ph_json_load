USE [YOUR_DATABSE]
GO

/****** Object:  StoredProcedure [dbo].[sp_FACT_health_load]    Script Date: 3/24/2026 12:46:40 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Jonny
-- Create date: 3/17/2026
-- Description:	LOAD FACT Health table
-- =============================================
CREATE PROCEDURE [dbo].[sp_FACT_health_load]
	-- Add the parameters for the stored procedure here

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO DW.FACT_health (
		[patient_id]
		,[heart_rate]
		,[weight]
		,[systolic]
		,[diastolic]
		,record_date
	)
	SELECT [patient_id]
		,[heart_rate]
		,[weight]
		,[systolic]
		,[diastolic]
		,record_date
	FROM health.STG_health_stats
END
GO


