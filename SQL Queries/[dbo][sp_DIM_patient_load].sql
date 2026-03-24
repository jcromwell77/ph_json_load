USE [YOUR_DATABSE]
GO

/****** Object:  StoredProcedure [dbo].[sp_DIM_patient_load]    Script Date: 3/24/2026 12:46:35 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Jonny
-- Create date: 3/17/2026
-- Description:	LOAD DIM Patient table
-- =============================================
CREATE PROCEDURE [dbo].[sp_DIM_patient_load] 
	-- Add the parameters for the stored procedure here
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	INSERT INTO DW.DIM_patient (
		[id]
		,birthdate
		,gender
		,[city]
		,[state]
		,[height]
		,[start_weight]
		,[start_systolic]
		,[start_diastolic]
	)
	SELECT sp.[id]
		,sp.birthdate
		,sp.gender
		,sp.[city]
		,sp.[state]
		,sp.[height]
		,sp.[start_weight]
		,sp.[start_systolic]
		,sp.[start_diastolic]
	FROM patient.STG_patients sp
	LEFT JOIN DW.DIM_patient dp ON sp.id = dp.id
		WHERE dp.id IS NULL
	GROUP BY sp.[id]
		,sp.birthdate
		,sp.gender
		,sp.[city]
		,sp.[state]
		,sp.[height]
		,sp.[start_weight]
		,sp.[start_systolic]
		,sp.[start_diastolic]
END
GO


