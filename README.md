# Sales Data Warehouse | Snowflake & dbt

## Project Overview

This project is a hands-on learning project focused on building a modern **Sales Data Warehouse** using **Snowflake** and **dbt Core**.

The main goal is to understand and apply fundamental Data Engineering and Data Warehousing concepts through a practical implementation, starting from raw sales data and transforming it into structured, analytics-ready data models.

This project is developed primarily for learning purposes, with an emphasis on understanding the complete data transformation workflow and industry-standard practices.

## Project Objectives

- Understand the fundamentals of Data Warehousing and dimensional modeling.
- Design and implement a Data Warehouse using Snowflake.
- Practice loading and managing raw data in Snowflake.
- Use dbt Core to transform raw data into structured models.
- Apply the ELT (Extract, Load, Transform) approach.
- Implement data quality checks using dbt tests.
- Build reusable and maintainable SQL transformation models.
- Document data models and understand dependencies between them.

## Technology Stack

| Technology | Purpose |
|---|---|
| Snowflake | Cloud Data Warehouse |
| dbt Core | Data Transformation and Modeling |
| SQL | Data Manipulation and Transformation |
| Git & GitHub | Version Control and Project Documentation |

## Architecture

The project follows a simplified modern ELT architecture:

```text
        Source Data
             |
             v
      Raw Data Files
             |
             v
         Snowflake
       (RAW Layer)
             |
             v
          dbt Core
             |
      +------+------+
      |             |
      v             v
   Staging       Intermediate
    Models         Models
      |             |
      +------+------+
             |
             v
      Marts Layer
             |
             v
    Analytics-Ready Data
```

## Data Warehouse Layers

The project is organized into three main transformation layers:

### 1. Raw Layer

- Stores the original source data in Snowflake.
- Preserves the raw structure of the imported datasets.
- Acts as the starting point for data transformations.

### 2. Staging Layer

- Cleans and standardizes raw data.
- Renames columns and applies consistent data types.
- Handles basic data quality issues.
- Creates a consistent foundation for downstream transformations.

### 3. Marts Layer

- Organizes transformed data into business-oriented models.
- Applies dimensional modeling concepts.
- Creates fact and dimension tables.
- Provides analytics-ready datasets for reporting and analysis.

## Data Modeling

The project aims to implement a dimensional data model using the **Star Schema** approach.

Potential models include:

**Fact Tables**
- `fact_sales`: Sales transactions and measurable business metrics.

**Dimension Tables**
- `dim_customers`: Customer information.
- `dim_products`: Product details and categories.
- `dim_dates`: Date-related attributes.
- `dim_stores`: Store information, if available.

The final schema will depend on the structure and availability of the source dataset.

## dbt Implementation

dbt Core is used to manage SQL transformations and data modeling.

Key concepts being practiced:

- Sources and source freshness.
- Staging, intermediate, and mart models.
- Model materializations (Views and Tables).
- Model dependencies and DAG.
- Generic and singular tests.
- Data documentation.
- Schema configuration.
- Reusable SQL transformations.

## Data Quality & Testing

Data quality is an important part of the project.

Planned dbt tests include:

- `not_null`: Ensuring critical fields are not null.
- `unique`: Checking uniqueness of primary keys.
- `relationships`: Validating relationships between fact and dimension tables.
- `accepted_values`: Validating categorical values.
- Custom SQL tests for business rules.

## Project Structure

```text
## Current Project Structure

```text
snowflake_ECOM_pr/
│
├── .venv312/
│
├── analyses/
│
├── logs/
│
├── macros/
│
├── models/
│   ├── example/
│   │   ├── my_first_dbt_model.sql
│   │   ├── my_second_dbt_model.sql
│   │   └── schema.yml
│   │
│   ├── marts/
│   │   └── fct_daily_order_revenue.sql
│   │
│   ├── staging/
│   │
│   └── sources.yml
│
├── seeds/
│
├── snapshots/
│
├── target/
│
├── tests/
│   ├── .gitkeep
│   └── snowflake.yml
│
├── .gitignore
├── dbt_project.yml
└── README.md
```
```
**Note:** This structure represents the current state of the project. New models, tests, macros, and configurations will be added as the project evolves.
```

*Note: This is the planned project structure and may evolve during development.*

## Learning Roadmap

The project will be developed incrementally:

- [ ] Understand and explore the source dataset.
- [ ] Design the initial Data Warehouse architecture.
- [ ] Create a Snowflake database, warehouse, and schemas.
- [ ] Load raw sales data into Snowflake.
- [ ] Configure dbt Core with the Snowflake adapter.
- [ ] Build staging models.
- [ ] Develop intermediate transformations.
- [ ] Design the dimensional model.
- [ ] Build fact and dimension tables.
- [ ] Implement dbt data quality tests.
- [ ] Generate dbt documentation.
- [ ] Validate the final models and transformations.

## Expected Outcomes

By completing this project, I aim to gain practical experience in:

- Data Warehouse architecture and design.
- Dimensional modeling and Star Schema.
- Snowflake database management.
- Modern ELT workflows.
- dbt development and testing.
- SQL-based data transformations.
- Data quality and documentation.
- Building analytics-ready data models.

## Project Status

**In Progress**

This is an educational project. Features and models will be added progressively as I explore and apply new Data Engineering concepts.

---

**Author:** Mohamed Radi

**Focus:** Data Engineering | Data Warehousing | SQL | Snowflake | dbt Core
