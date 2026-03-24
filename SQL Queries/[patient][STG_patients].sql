USE [YOUR_DATABSE]
GO

/****** Object:  Table [patient].[STG_patients]    Script Date: 3/24/2026 12:46:23 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [patient].[STG_patients](
	[id] [nvarchar](4000) NULL,
	[birthdate] [nvarchar](4000) NULL,
	[gender] [nvarchar](4000) NULL,
	[city] [nvarchar](4000) NULL,
	[state] [nvarchar](4000) NULL,
	[height] [nvarchar](4000) NULL,
	[start_weight] [nvarchar](4000) NULL,
	[start_systolic] [nvarchar](4000) NULL,
	[start_diastolic] [nvarchar](4000) NULL,
	[create_date] [nvarchar](4000) NULL,
	[updated_date] [nvarchar](4000) NULL
) ON [PRIMARY]
GO


