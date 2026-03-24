USE [YOUR_DATABSE]
GO

/****** Object:  Table [health].[STG_health_stats]    Script Date: 3/24/2026 12:46:12 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [health].[STG_health_stats](
	[patient_id] [nvarchar](4000) NULL,
	[heart_rate] [nvarchar](4000) NULL,
	[weight] [nvarchar](4000) NULL,
	[systolic] [nvarchar](4000) NULL,
	[diastolic] [nvarchar](4000) NULL,
	[record_date] [nvarchar](4000) NULL,
	[ingested_at] [nvarchar](4000) NULL,
	[source_file] [nvarchar](4000) NULL
) ON [PRIMARY]
GO

ALTER TABLE [health].[STG_health_stats] ADD  CONSTRAINT [DF_STG_health_stats_ingested_at]  DEFAULT (getdate()) FOR [ingested_at]
GO


