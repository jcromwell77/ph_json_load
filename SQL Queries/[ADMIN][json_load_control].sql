USE [YOUR_DATABSE]
GO

/****** Object:  Table [ADMIN].[json_load_control]    Script Date: 3/24/2026 12:45:46 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [ADMIN].[json_load_control](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[file_path] [nvarchar](500) NOT NULL,
	[year_num] [smallint] NOT NULL,
	[status] [nvarchar](20) NOT NULL,
	[rows_loaded] [int] NULL,
	[error_message] [nvarchar](500) NULL,
	[start_datetime] [datetime] NOT NULL,
	[end_datetime] [datetime] NULL,
 CONSTRAINT [pk_json_load_control] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [ADMIN].[json_load_control] ADD  DEFAULT ('PENDING') FOR [status]
GO

ALTER TABLE [ADMIN].[json_load_control] ADD  DEFAULT (getdate()) FOR [start_datetime]
GO


