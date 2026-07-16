<div align="center">

# Modern Data Stack Pipeline

### Enterprise-Grade Data Engineering & Analytics Engineering Pipeline

An end-to-end **Modern Data Stack** built using **Python, PostgreSQL, SSIS, dbt, and Power BI** for scalable ETL, dimensional modeling, analytics engineering, and business intelligence.

<p align="center">

![Python](https://img.shields.io/badge/Python-3.12-blue?style=for-the-badge&logo=python)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-blue?style=for-the-badge&logo=postgresql)
![dbt](https://img.shields.io/badge/dbt-1.11-orange?style=for-the-badge&logo=dbt)
![SSIS](https://img.shields.io/badge/SSIS-Visual%20Studio-purple?style=for-the-badge)
![Power BI](https://img.shields.io/badge/Power_BI-Business_Intelligence-yellow?style=for-the-badge&logo=powerbi)
![Git](https://img.shields.io/badge/Git-Version_Control-red?style=for-the-badge&logo=git)
![GitHub](https://img.shields.io/badge/GitHub-Repository-black?style=for-the-badge&logo=github)

</p>

</div>

---

# Overview

Modern organizations generate large volumes of operational data from multiple business systems. Converting this raw data into reliable, analytics-ready datasets requires scalable ETL pipelines, standardized data models, automated quality checks, and business intelligence solutions.

This project demonstrates the implementation of a complete **Modern Data Stack** using industry-standard data engineering and analytics engineering practices.

The pipeline automates the complete data lifecycle—from ingestion of raw enterprise datasets to dimensional modeling and executive dashboards—using modular, production-inspired architecture.

---

# Project Objectives

- Build a scalable end-to-end ETL pipeline.
- Automate data ingestion and transformation.
- Design an enterprise PostgreSQL data warehouse.
- Implement layered dbt transformations.
- Develop analytics-ready dimensional models.
- Apply automated data quality testing.
- Create reusable business metrics.
- Deliver executive dashboards through Power BI.
- Follow modern analytics engineering best practices.

---

# Technology Stack

| Layer | Technologies |
|---------|-------------|
| Programming | Python |
| Database | PostgreSQL |
| ETL | Python, SSIS |
| Analytics Engineering | dbt |
| Data Modeling | Star Schema |
| Business Intelligence | Power BI |
| Version Control | Git & GitHub |

---

# Key Features

- Enterprise-grade ETL pipeline
- Automated data ingestion
- PostgreSQL Data Warehouse
- SSIS integration pipeline
- Layered dbt architecture
- Star schema dimensional modeling
- Automated data validation
- Modular SQL transformations
- Analytics-ready data marts
- Executive Power BI dashboards
- Documentation-driven engineering
- Reusable analytics models

---
# Enterprise Architecture

```
                                   Raw Enterprise Data
┌─────────────────────────────────────────────────────────────────────────────┐
│                                                                             │
│     Excel Files     CSV Files     Financial Reports     Operational Data     │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
                                     │
                                     ▼
                         Python ETL Automation Pipeline
                     (Extract → Clean → Transform → Load)
                                     │
                                     ▼
                        PostgreSQL Enterprise Data Warehouse
                                     │
                                     ▼
                        SSIS Data Integration & Validation
                                     │
                                     ▼
                          dbt Analytics Engineering Layer
                                     │
             ┌───────────────────────┴────────────────────────┐
             │                                                │
             ▼                                                ▼
      Dimension Tables                                  Fact Tables
             │                                                │
             └───────────────────────┬────────────────────────┘
                                     ▼
                           Power BI Business Dashboard
```

---

# Data Pipeline Workflow

```
Raw Enterprise Data
        │
        ▼
──────────────────────────────
      Python ETL Pipeline
──────────────────────────────
Extract
        │
        ▼
Data Cleaning
        │
        ▼
Transformation
        │
        ▼
Data Validation
        │
        ▼
PostgreSQL Database
        │
        ▼
SSIS Pipeline
        │
        ▼
dbt Transformations
        │
        ▼
Analytics Warehouse
        │
        ▼
Power BI Dashboards
```

---

# dbt Layered Architecture

```
                        Sources
                           │
        ┌──────────────────┼──────────────────┐
        │                  │                  │
        ▼                  ▼                  ▼
     data             gearbox      innovation_pipeline
                                           │
                                           ▼
                                   protein_actual

                           │
                           ▼

──────────────────────────────────────────────
           STAGING LAYER
──────────────────────────────────────────────

stg_data

stg_gearbox

stg_innovation_pipeline

stg_protein_actual

                           │
                           ▼

──────────────────────────────────────────────
        INTERMEDIATE LAYER
──────────────────────────────────────────────

int_sales

int_projects

                           │
                           ▼

──────────────────────────────────────────────
          MART LAYER
──────────────────────────────────────────────

Dimensions

├── dim_product

├── dim_project

├── dim_date

├── dim_factory

└── dim_region

Facts

├── fact_sales

└── fact_projects
```

---

# Repository Structure

```
modern-data-stack-pipeline
│
├── data
│   ├── raw_data
│   └── processed_data
│
├── python
│   ├── extract.py
│   ├── transform.py
│   ├── load.py
│   ├── main.py
│   └── utils.py
│
├── database
│   ├── schema.sql
│   └── warehouse_design.sql
│
├── ssis
│   ├── Turbo_ETL_Project.dtproj
│   └── Packages
│
├── dbt
│   └── turbo_transformations
│       ├── models
│       │   ├── staging
│       │   ├── intermediate
│       │   └── marts
│       │
│       ├── macros
│       ├── tests
│       ├── snapshots
│       ├── analyses
│       ├── seeds
│       ├── target
│       └── dbt_project.yml
│
├── powerbi
│
├── docs
│
├── requirements.txt
│
├── .gitignore
│
└── README.md
```

---

# ETL Process

### Step 1 — Extract

- Read raw enterprise Excel datasets
- Load operational business reports
- Import financial and innovation datasets

↓

### Step 2 — Transform

- Clean invalid records
- Standardize data types
- Normalize column names
- Remove duplicates
- Handle missing values
- Apply business rules

↓

### Step 3 — Load

- Load processed data into PostgreSQL
- Maintain relational integrity
- Prepare warehouse-ready tables

↓

### Step 4 — Analytics Engineering

- Create staging models
- Build intermediate business models
- Design star schema dimensions
- Generate fact tables
- Execute automated dbt tests

↓

### Step 5 — Business Intelligence

- Build executive dashboards
- Perform KPI analysis
- Enable interactive reporting
- Support business decision-making

---
# Data Warehouse Design

The analytics warehouse follows a **Star Schema** architecture to optimize analytical queries, simplify reporting, and improve dashboard performance.

The warehouse is organized into **Dimension Tables** that provide descriptive business context and **Fact Tables** that store measurable business metrics.

---

# Star Schema

```
                         dim_date
                             │
                             │
                             │
dim_product ───────── fact_sales ───────── dim_region
                             │
                             │
                             │
                        dim_factory


                        dim_project
                             │
                             │
                             ▼
                     fact_projects
```

---

# Dimension Models

### dim_product

Stores standardized product information used across all analytical workloads.

| Attribute | Description |
|------------|-------------|
| Grain | One row per unique product |
| Primary Key | product_code |
| Records | 370 |

---

### dim_project

Stores innovation project master data and project attributes.

| Attribute | Description |
|------------|-------------|
| Grain | One row per project and source |
| Primary Key | project_name + project_source |
| Records | 322 |

---

### dim_date

Provides a reusable calendar dimension for time-based analytics.

| Attribute | Description |
|------------|-------------|
| Grain | One row per calendar date |
| Records | 49 |

---

### dim_region

Stores standardized geographical information.

| Attribute | Description |
|------------|-------------|
| Records | 83 |

---

### dim_factory

Stores manufacturing facility information.

| Attribute | Description |
|------------|-------------|
| Records | 4 |

---

# Fact Models

## fact_sales

Central fact table containing transactional sales metrics.

### Business Metrics

- Sales Quantity
- Quantity (Ton)
- Gross Sales
- Normal Discount
- Total Discount
- Net Sales
- Gross Profit
- Gross Profit %

### Grain

One row per product, region, factory, channel and sales month.

### Records

**262,893+**

---

## fact_projects

Stores innovation pipeline and product development metrics.

### Business Metrics

- Expected Revenue (24 Months)
- Expected Revenue (2026)
- Actual Monthly Sales
- Actual Gross Profit
- Actual Net Profit

### Records

**322**

---

# dbt Models

| Layer | Models |
|---------|---------|
| Sources | 4 |
| Staging | 4 |
| Intermediate | 2 |
| Dimensions | 5 |
| Facts | 2 |
| Total Models | **13** |

---

# Data Quality

Data quality is enforced using **dbt tests** to ensure consistency, integrity, and reliability across the warehouse.

Implemented validations include:

- Primary Key validation
- Unique constraint validation
- Not Null validation
- Source freshness validation
- Business rule validation
- Duplicate detection
- Referential integrity checks

---

# Project Statistics

| Metric | Value |
|---------|------:|
| Source Systems | 4 |
| dbt Models | 13 |
| dbt Tests | 15 |
| Staging Models | 4 |
| Intermediate Models | 2 |
| Dimension Tables | 5 |
| Fact Tables | 2 |
| Products | 370 |
| Projects | 322 |
| Regions | 83 |
| Factories | 4 |
| Calendar Dates | 49 |
| Sales Records | 262,893+ |

---

# Engineering Highlights

- Developed a complete end-to-end Modern Data Stack using Python, PostgreSQL, SSIS, dbt, and Power BI.
- Designed a layered dbt architecture consisting of staging, intermediate, and mart layers for maintainable SQL transformations.
- Built a dimensional warehouse using Star Schema principles to improve analytical performance.
- Standardized product dimensions by consolidating duplicate product descriptions into **370 unique business entities**.
- Generated analytics-ready fact tables containing over **262K sales records** for reporting and dashboarding.
- Implemented automated documentation and metadata using dbt.
- Applied automated data quality testing to ensure consistency and reliability across analytical models.
- Built reusable SQL models to simplify downstream reporting and business intelligence development.

---

# Performance Optimization

The project incorporates several engineering best practices:

- Modular SQL transformations
- Layered data architecture
- Reusable business logic
- Automated documentation
- Automated testing
- Optimized dimensional modeling
- Clean separation of staging and business logic
- Enterprise-ready warehouse design
- Maintainable project structure
- Scalable analytics engineering workflow

---
# Dashboard Preview

The Power BI dashboard provides business users with interactive visualizations for monitoring sales performance, product trends, regional performance, factory analysis, and innovation pipeline metrics.

## Executive Dashboard

> *(Add Screenshot Here)*

```
docs/dashboard_overview.png
```

---

## Sales Performance Dashboard

> *(Add Screenshot Here)*

```
docs/dashboard_sales.png
```

---

## Product Analytics Dashboard

> *(Add Screenshot Here)*

```
docs/dashboard_product.png
```

---

## Innovation Pipeline Dashboard

> *(Add Screenshot Here)*

```
docs/dashboard_pipeline.png
```

---

# dbt Documentation

The project leverages **dbt** to automate analytics engineering workflows and maintain comprehensive project documentation.

Implemented documentation includes:

- Source Documentation
- Model Documentation
- Column-Level Documentation
- Data Lineage Graph
- Automated Data Quality Tests
- Metadata Generation
- Business Logic Documentation

### dbt Lineage Graph

> *(Add Screenshot Here)*

```
docs/dbt_lineage.png
```

---

# Installation

## Clone the Repository

```bash
git clone https://github.com/adityamsr2606/modern-data-stack-pipeline.git

cd modern-data-stack-pipeline
```

---

## Create Virtual Environment

```bash
python -m venv .venv
```

---

## Activate Environment

### Windows

```bash
.venv\Scripts\activate
```

### Linux / macOS

```bash
source .venv/bin/activate
```

---

## Install Dependencies

```bash
pip install -r requirements.txt
```

---

# Running the Python ETL Pipeline

```bash
python python/main.py
```

---

# Running SSIS Package

Execute the SSIS package from Visual Studio or SQL Server Integration Services Catalog.

---

# Running dbt

Navigate to the dbt project.

```bash
cd dbt/turbo_transformations
```

Install dependencies.

```bash
dbt deps
```

Validate the project.

```bash
dbt debug
```

Run all models.

```bash
dbt run
```

Run tests.

```bash
dbt test
```

Generate documentation.

```bash
dbt docs generate
```

Launch documentation.

```bash
dbt docs serve
```

---

# Project Workflow

```
Extract
   │
   ▼
Transform
   │
   ▼
Load
   │
   ▼
PostgreSQL
   │
   ▼
SSIS
   │
   ▼
dbt
   │
   ▼
Star Schema
   │
   ▼
Power BI
```

---

# Future Enhancements

- CI/CD using GitHub Actions
- Docker containerization
- Apache Airflow orchestration
- Incremental dbt models
- Snapshot implementation
- Data observability
- Great Expectations integration
- Snowflake migration
- Azure Data Factory integration
- Cloud deployment
- Real-time streaming pipeline
- Automated monitoring dashboards

---

# Skills Demonstrated

### Data Engineering

- Python ETL
- PostgreSQL
- SSIS
- SQL
- Data Warehousing

### Analytics Engineering

- dbt
- Star Schema
- Data Modeling
- Data Quality
- Data Documentation

### Business Intelligence

- Power BI
- KPI Development
- Dashboard Design
- Business Reporting

### Software Engineering

- Git
- GitHub
- Modular Architecture
- Documentation
- Version Control

---

# Repository Statistics

```
Language        : Python + SQL

Architecture    : Modern Data Stack

Warehouse       : PostgreSQL

Transformation  : dbt

Visualization   : Power BI

Data Models     : 13

Dimension Tables: 5

Fact Tables     : 2

Tests           : 15

Sales Records   : 262,893+

Products        : 370

Projects        : 322
```

---

# Contributing

Contributions, suggestions, and improvements are welcome.

If you would like to improve this project:

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Open a Pull Request

---

# License

This project is licensed under the **MIT License**.

---

# Author

## Aditya Mohan Srivastava
