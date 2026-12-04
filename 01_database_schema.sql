USE [PharmDataSetCMS]
GO
/****** Object:  Table [dbo].[fact_MedicareDrugSpending]    Script Date: 12/4/2026 2:26:46 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[fact_MedicareDrugSpending](
	[ReportingYear] [int] NULL,
	[OriginalReportingPeriod] [nvarchar](50) NOT NULL,
	[QuartersIncluded] [int] NULL,
	[HCPCS_Cd] [nvarchar](50) NOT NULL,
	[HCPCS_Desc] [nvarchar](50) NOT NULL,
	[Brnd_Name] [nvarchar](50) NOT NULL,
	[Gnrc_Name] [nvarchar](50) NULL,
	[Tot_Benes] [int] NOT NULL,
	[Tot_Clms] [int] NOT NULL,
	[TotalSpending] [decimal](18, 2) NULL,
	[AvgSpendingPerBeneficiary] [decimal](18, 2) NULL,
	[AvgSpendingPerClaim] [decimal](18, 2) NULL,
	[DrugProductKey] [int] NOT NULL,
	[ReportingPeriodKey] [int] NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[dim_ReportingPeriod]    Script Date: 12/4/2026 2:26:46 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[dim_ReportingPeriod](
	[ReportingYear] [int] NULL,
	[OriginalReportingPeriod] [nvarchar](50) NOT NULL,
	[QuartersIncluded] [int] NULL,
	[ReportingPeriodKey] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dim_ReportingPeriod] PRIMARY KEY CLUSTERED 
(
	[ReportingPeriodKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[dim_DrugProduct]    Script Date: 12/4/2026 2:26:46 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[dim_DrugProduct](
	[Brnd_Name] [nvarchar](50) NOT NULL,
	[Gnrc_Name] [nvarchar](50) NULL,
	[HCPCS_Cd] [nvarchar](50) NOT NULL,
	[HCPCS_Desc] [nvarchar](50) NOT NULL,
	[DrugProductKey] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dim_DrugProduct] PRIMARY KEY CLUSTERED 
(
	[DrugProductKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[vw_MedicareDrugSpending]    Script Date: 12/4/2026 2:26:46 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[vw_MedicareDrugSpending]
AS
SELECT
    f.DrugProductKey,
    d.Brnd_Name AS BrandName,
    d.Gnrc_Name AS GenericName,
    d.HCPCS_Cd AS HCPCSCode,
    d.HCPCS_Desc AS HCPCSDescription,

    f.ReportingPeriodKey,
    p.ReportingYear,
    p.OriginalReportingPeriod,
    p.QuartersIncluded,

    f.Tot_Benes AS Beneficiaries,
    f.Tot_Clms AS Claims,
    f.TotalSpending,
    f.AvgSpendingPerBeneficiary,
    f.AvgSpendingPerClaim

FROM fact_MedicareDrugSpending AS f
INNER JOIN dim_DrugProduct AS d
    ON f.DrugProductKey = d.DrugProductKey
INNER JOIN dim_ReportingPeriod AS p
    ON f.ReportingPeriodKey = p.ReportingPeriodKey;

GO
/****** Object:  Table [dbo].[Medicare Quarterly Part B Spending by Drug]    Script Date: 12/4/2026 2:26:46 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Medicare Quarterly Part B Spending by Drug](
	[Brnd_Name] [nvarchar](50) NOT NULL,
	[Gnrc_Name] [nvarchar](50) NULL,
	[HCPCS_Cd] [nvarchar](50) NOT NULL,
	[HCPCS_Desc] [nvarchar](50) NOT NULL,
	[Year] [nvarchar](50) NOT NULL,
	[Tot_Benes] [int] NOT NULL,
	[Tot_Clms] [int] NOT NULL,
	[Tot_Spndng] [float] NOT NULL,
	[Avg_Spnd_Per_Bene] [float] NOT NULL,
	[Avg_Spnd_Per_Clm] [float] NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[stg_MedicareDrugSpending_v2]    Script Date: 12/4/2026 2:26:46 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[stg_MedicareDrugSpending_v2](
	[Brnd_Name] [nvarchar](50) NOT NULL,
	[Gnrc_Name] [nvarchar](50) NULL,
	[HCPCS_Cd] [nvarchar](50) NOT NULL,
	[HCPCS_Desc] [nvarchar](50) NOT NULL,
	[ReportingYear] [int] NULL,
	[OriginalReportingPeriod] [nvarchar](50) NOT NULL,
	[QuartersIncluded] [int] NULL,
	[Tot_Benes] [int] NOT NULL,
	[Tot_Clms] [int] NOT NULL,
	[TotalSpending] [decimal](18, 2) NULL,
	[AvgSpendingPerBeneficiary] [decimal](18, 2) NULL,
	[AvgSpendingPerClaim] [decimal](18, 2) NULL
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[fact_MedicareDrugSpending]  WITH CHECK ADD  CONSTRAINT [FK_Fact_DrugProduct] FOREIGN KEY([DrugProductKey])
REFERENCES [dbo].[dim_DrugProduct] ([DrugProductKey])
GO
ALTER TABLE [dbo].[fact_MedicareDrugSpending] CHECK CONSTRAINT [FK_Fact_DrugProduct]
GO
ALTER TABLE [dbo].[fact_MedicareDrugSpending]  WITH CHECK ADD  CONSTRAINT [FK_Fact_ReportingPeriod] FOREIGN KEY([ReportingPeriodKey])
REFERENCES [dbo].[dim_ReportingPeriod] ([ReportingPeriodKey])
GO
ALTER TABLE [dbo].[fact_MedicareDrugSpending] CHECK CONSTRAINT [FK_Fact_ReportingPeriod]
GO
