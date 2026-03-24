USE [YOUR_DATABSE]
GO

/****** Object:  Table [DW].[DIM_patient]    Script Date: 3/24/2026 12:45:58 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [DW].[DIM_patient](
	[id] [varchar](50) NOT NULL,
	[birthdate] [date] NOT NULL,
	[gender] [char](1) NOT NULL,
	[city] [varchar](50) NOT NULL,
	[state] [varchar](50) NOT NULL,
	[height] [tinyint] NOT NULL,
	[start_weight] [float] NOT NULL,
	[start_systolic] [tinyint] NOT NULL,
	[start_diastolic] [tinyint] NOT NULL,
 CONSTRAINT [pk_dim_patient] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


