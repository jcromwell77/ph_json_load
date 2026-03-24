USE [YOUR_DATABSE]
GO

/****** Object:  Table [DW].[FACT_health]    Script Date: 3/24/2026 12:46:06 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [DW].[FACT_health](
	[patient_id] [varchar](50) NOT NULL,
	[heart_rate] [tinyint] NOT NULL,
	[weight] [float] NOT NULL,
	[systolic] [tinyint] NOT NULL,
	[diastolic] [tinyint] NOT NULL,
	[record_date] [date] NOT NULL
) ON [PRIMARY]
GO


