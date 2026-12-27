# Medicare Behavioral Healthcare Analytics & Provider Trends Dashboard

**[View Live Dashboard on Tableau Public →] https://public.tableau.com/app/profile/renusri.periketi4831/viz/Book1_17909944772050/MedicareMentalHealthAccess2019-2024**

## Overview

An end-to-end healthcare analytics project investigating behavioral health provider availability, geographic access disparities, unmet counseling needs, and Medicare reimbursement patterns across the United States.

The project integrates multiple federal datasets through a reproducible analytical pipeline, incorporating data extraction, profiling, cleaning, validation, SQL data modeling, statistical analysis, and interactive reporting.

**Intended Audience:** Healthcare administrators, public health researchers, policymakers, and healthcare program teams.

## Research Questions

- How has Medicare-billing behavioral health provider availability changed between 2019 and 2024?
- Which provider specialties experienced the greatest declines?
- Is provider availability associated with unmet counseling needs?
- Which states experience the greatest behavioral health access gaps?
- Which demographic groups report greater unmet counseling needs?
- How are Medicare payments distributed across behavioral health services?
- Is reimbursement associated with changes in provider availability?
- How sensitive are geographic access rankings to different scoring assumptions?
- Which providers exhibit unusual billing patterns?

### Run Locally

Clone the repository:

```bash
git clone https://github.com/rperiketi/healthcare-provider-analytics.git
cd healthcare-provider-analytics
```

Create a virtual environment:

```bash
python -m venv .venv
```

Activate the environment on Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Activate the environment on macOS or Linux:

```bash
source .venv/bin/activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Execute the analytical pipeline:

```bash
python src/ingest.py
python src/profile_data.py
python src/clean_data.py
python src/build_warehouse.py
python src/analyze.py
```

The pipeline generates cleaned datasets, analytical tables, validation results, statistical outputs, and Tableau-ready CSV files.

## Repository Structure

```text
healthcare-provider-analytics/
├── src/
│   ├── ingest.py
│   ├── profile_data.py
│   ├── clean_data.py
│   ├── build_warehouse.py
│   └── analyze.py
├── sql/
├── data/
│   ├── raw/
│   └── processed/
├── tableau/
│   └── data/
├── docs/
├── requirements.txt
└── README.md
```


## Data Sources

| Source | Period | Analytical Purpose |
|---|---|---|
| CMS Medicare Provider Data | 2019–2024 | Provider availability, specialties, utilization, and payments |
| CMS Geography and Service Data | 2019–2024 | Procedure-level utilization and reimbursement |
| CDC Household Pulse Survey | 2020–2022 | Unmet counseling needs and demographic disparities |
| U.S. Census Population Estimates | Annual estimates | Population-adjusted geographic comparisons |


## Project Structure

├── src/ Python ETL and analysis scripts

├── sql/ Layered SQL models + automated data tests

├── data/raw/ Raw CMS/CDC downloads (not tracked in git)

├── data/processed/ Cleaned Parquet files (not tracked in git)

├── tableau/data/ CSV exports feeding the dashboard

├── docs/ Data profile, validation report, analysis findings

└── docs/figures/ Supporting charts (PNG)


## Key Findings

| Metric | Result |
|---|---:|
| Behavioral health providers in 2019 | 60,351 |
| Behavioral health providers in 2024 | 52,209 |
| Overall provider count change | -13.5% |
| Like-for-like provider count change | -19.2% |
| Psychologist provider count change | -26.0% |
| Social worker provider count change | -24.5% |
| Psychiatry provider count change | -9.2% |
| Providers per 100,000 residents in 2024 | 15.36 |
| Total Medicare payments in 2024 | $1.48B |
| Medicare payment per service in 2024 | $69.31 |
| Billing outliers flagged | 912 (1.75%) |



### Dataset Scale

| Dataset | Records |
|---|---:|
| Raw Medicare provider-year records | 7,302,541 |
| Selected behavioral health provider-year records | 322,304 |
| Behavioral health geography-service records | 10,528 |
| CDC survey estimates | 10,404 |
| Geographic jurisdictions | 51 |
| Selected HCPCS procedure codes | 21 |

### Key Data Fields

| Dataset | Key Fields | Derived Metrics |
|---|---|---|
| CMS Provider | NPI, provider specialty, state, service counts, beneficiary counts, payments | Provider counts, annual changes, payments per service |
| CMS Service | HCPCS code, procedure description, geography, service volume, average payment | Service mix, reimbursement benchmarks |
| CDC Survey | Indicator, demographic group, subgroup, state, estimate, confidence intervals, reporting period | Unmet counseling need, demographic disparities |
| Census | State, year, population | Providers per 100,000 residents |

## Technical Architecture

```mermaid
flowchart TD
    A[CMS Provider Data] --> E[Python Data Ingestion]
    B[CMS Service Data] --> E
    C[CDC Survey Data] --> E
    D[Census Population Data] --> E
    E --> F[Data Profiling]
    F --> G[Data Cleaning and Validation]
    G --> H[Parquet Storage]
    H --> I[DuckDB SQL Warehouse]
    I --> J[Staging Tables]
    J --> K[Dimensions and Fact Tables]
    K --> L[Analytical Data Marts]
    L --> M[Python Statistical Analysis]
    L --> N[Tableau Dashboard]
    M --> O[Findings and Documentation]
    M --> N
```

## Data Extraction and Profiling

Developed a data ingestion workflow to retrieve public healthcare and population datasets from multiple federal platforms.

Data profiling included:

- Understanding dataset structure and column definitions.
- Examining reporting periods and geographic coverage.
- Reviewing record counts, data types, and schema consistency.
- Identifying unique record identifiers.
- Examining categorical distributions.
- Identifying missing values and suppressed survey estimates.
- Evaluating dataset compatibility before integration.
- Documenting source characteristics and analytical assumptions.

## Data Cleaning and Preparation

### Data Quality Challenges and Solutions

| Challenge | Approach |
|---|---|
| Multiple source formats | Standardized analytical fields and schemas |
| Unique record identification | Used National Provider Identifier (NPI) and reporting year |
| Duplicate records | Validated uniqueness of NPI-year combinations |
| Missing values | Preserved missing values instead of assuming zero |
| Suppressed survey estimates | Preserved 490 suppressed CDC estimates as NULL |
| Invalid numeric values | Validated payment, beneficiary, and service counts |
| Data types and formatting | Standardized numeric, categorical, and date fields |
| Geographic inconsistencies | Standardized state names and geographic identifiers |
| Category inconsistencies | Grouped provider specialties and HCPCS procedures |
| Temporal inconsistencies | Aligned relevant reporting periods across datasets |
| Historical comparability | Applied like-for-like provider comparisons |
| Division by zero | Used NULLIF in analytical calculations |

### Inclusion and Exclusion Criteria

- Included selected behavioral health provider specialties.
- Included 21 relevant behavioral health HCPCS procedure codes.
- Restricted geographic analysis to the 50 states and Washington, DC.
- Excluded records outside the selected geographic jurisdictions.
- Excluded newly eligible counselors and marriage and family therapists from like-for-like historical comparisons.
- Preserved suppressed survey estimates without interpreting them as zero.

### Historical Record Comparability

Medicare expanded eligibility to additional behavioral health provider categories in 2024.

To avoid misleading historical comparisons, the analysis distinguishes between:

- Overall provider counts, including newly eligible categories.
- Like-for-like provider counts, using comparable specialties across reporting years.

This ensures that changes in eligibility are not incorrectly interpreted as changes in the existing provider workforce.

## Data Integration and SQL Modeling

Built a layered analytical warehouse using DuckDB and SQL.

```mermaid
flowchart LR
    A[Raw CSV Files] --> B[Cleaned Parquet Files]
    B --> C[Staging]
    C --> D[Dimensions]
    C --> E[Fact Tables]
    D --> E
    E --> F[Data Marts]
    F --> G[Statistical Analysis]
    F --> H[Tableau]
```

### Warehouse Layers

| Layer | Purpose |
|---|---|
| Staging | Standardized source datasets |
| Dimensions | State, provider type, and service reference tables |
| Fact Tables | Provider supply, reimbursement, and counseling demand |
| Data Marts | Dashboard-ready analytical datasets |

### Record Matching and Joins

Datasets were integrated using standardized geographic identifiers and relevant reporting periods.

- Combined provider supply with population estimates to calculate provider density.
- Aggregated survey estimates at the state level.
- Aligned provider supply with relevant survey reporting periods.
- Combined demand, supply, and reimbursement metrics through state-level joins.
- Used state and year information for historical comparisons.
- Maintained appropriate analytical grain to reduce the risk of duplicate aggregation.

Integration was performed at the geographic and reporting-period level rather than attempting to match individual patients across unrelated datasets.

### SQL Techniques

- Common Table Expressions (CTEs)
- LEFT JOIN operations
- GROUP BY and aggregate functions
- Conditional aggregation
- CASE WHEN expressions
- Window functions
  - LAG
  - FIRST_VALUE
  - PERCENT_RANK
- NULL handling
- Division-by-zero protection
- Year-over-year percentage changes
- Population-adjusted rates
- Composite scoring and geographic ranking

### Population-Adjusted Provider Availability

Provider density was calculated as:

```
Providers per 100,000 residents =
(Provider Count / Resident Population) * 100,000
```

This enables more meaningful comparisons between states with different population sizes.

## Data Validation and Quality Assurance

Implemented automated validation throughout the analytical pipeline.

### Cleaning Validation

Validation checks included:

- Provider identifier completeness.
- Duplicate NPI-year record detection.
- Numeric and date validity.
- Payment amount validation.
- State-year coverage.
- Procedure code coverage.
- Survey percentage range validation.
- Confidence interval consistency.
- Preservation of suppressed estimates.

### Warehouse Validation

Nine automated SQL tests passed in the latest local execution.

Validation focused on:

- Dimension completeness.
- Analytical record uniqueness.
- Population coverage.
- Source-to-warehouse consistency.
- Valid access gap scores.
- Historical KPI coverage.
- Like-for-like comparison validity.
- Reimbursement benchmark availability.
- Payment percentage reconciliation.

### Documentation

Data profiling results, cleaning assumptions, validation outcomes, and analytical findings are documented separately to support transparency and reproducibility.

## Statistical Analysis

| Method | Application |
|---|---|
| Descriptive statistics | Counts, averages, percentages, and distributions |
| Percentage change | Historical provider comparisons |
| Spearman rank correlation | Associations between supply, demand, and reimbursement |
| Statistical significance testing | Interpretation of correlation p-values |
| Percentile ranking | Geographic access gap scoring |
| Sensitivity analysis | Stability of state rankings |
| Robust z-score | Provider billing outlier detection |
| Log transformation | Handling skewed billing distributions |
| Median absolute deviation | Robust measurement of billing variability |

### Association Analysis

Spearman rank correlation was used to examine monotonic relationships between state-level variables.

| Relationship | Spearman Correlation | p-value |
|---|---:|---:|
| Provider availability vs. unmet counseling need | -0.57 | < 0.001 |
| Provider availability vs. received counseling | +0.55 | < 0.001 |
| Reimbursement vs. provider count change | +0.55 | < 0.001 |

These results indicate statistically significant associations but do not establish causation.

### Access Gap Score

Developed a composite state-level score combining provider scarcity and unmet counseling need.

```mermaid
flowchart TD
    A[Provider Availability] --> C[Provider Scarcity Percentile]
    B[Unmet Counseling Need] --> D[Demand Percentile]
    C --> E[Composite Access Gap Score]
    D --> E
    E --> F[State Ranking]
    F --> G[Sensitivity Analysis]
```

Alternative weighting scenarios were evaluated to assess whether priority-state rankings remained stable under different assumptions.

### Billing Outlier Detection

Applied robust statistical techniques to identify unusual provider billing patterns.

The methodology included:

- Log transformation of skewed billing metrics.
- Provider specialty-level comparisons.
- Median and median absolute deviation calculations.
- Robust z-score calculation.
- Identification of unusual observations for further review.

Statistical outliers are not interpreted as confirmed fraud.


### Additional Findings

- States with lower provider availability generally reported higher unmet counseling needs.
- Psychotherapy accounted for approximately 74.1% of payments across the selected behavioral health services.
- Adults with disabilities reported substantially greater unmet counseling needs than adults without disabilities.
- Younger adults reported greater unmet counseling needs than older adults.
- Higher relative reimbursement was associated with more favorable provider count changes.
- Seven states consistently appeared among the top ten access-gap states across the tested sensitivity scenarios.

| Visualization | Analytical Purpose |
|---|---|
| KPI Cards | Communicate national summary metrics |
| Line Charts | Compare historical provider trends |
| Geographic Map | Identify geographic access disparities |
| Scatterplots | Examine relationships between variables |
| Demographic Heatmap | Compare unmet need across population groups |
| Horizontal Bar Chart | Compare service payment distributions |

### Reporting and Communication

The dashboard emphasizes:

- Clear metric definitions.
- Understandable chart titles.
- Consistent measurement units.
- Meaningful comparisons.
- Transparent analytical assumptions.
- Statistical interpretation.
- Actionable findings and limitations.

## Potential Business Applications

| Stakeholder | Potential Application |
|---|---|
| Healthcare Administrators | Identify potential provider shortages and service needs |
| Public Health Researchers | Investigate healthcare access disparities |
| Policymakers | Prioritize geographic areas for further investigation |
| Healthcare Program Teams | Identify underserved populations |
| Medical Education Teams | Explore population needs that may inform educational planning |

## Technology Stack

| Technology | Application |
|---|---|
| Python | Data ingestion, processing, validation, and statistical analysis |
| Pandas | Data manipulation and analytical processing |
| DuckDB | Local analytical database and large-file processing |
| SQL | Data integration, transformation, and modeling |
| SciPy | Statistical analysis |
| NumPy | Numerical calculations |
| Matplotlib | Supporting statistical visualizations |
| Parquet | Efficient processed data storage |
| Tableau Public | Interactive dashboards and reporting |
| Git and GitHub | Version control and documentation |
| VS Code | Development environment |

## Reproducibility

The project separates raw data, processed data, analytical models, reporting outputs, and documentation.

Reproducibility practices include:

- Script-based data extraction and transformation.
- Consistent data cleaning rules.
- Documented inclusion and exclusion criteria.
- Automated data quality checks.
- Modular SQL transformations.
- Reusable analytical data marts.
- Documented statistical methods.
- Version-controlled source code.
- Separation of raw and processed datasets.

## Limitations and Assumptions

- Medicare billing records represent only part of the behavioral health workforce.
- CDC survey estimates represent the broader adult population rather than exclusively Medicare beneficiaries.
- Provider data and survey data cover different reporting periods.
- State-level associations do not establish causation.
- Geographic averages may conceal local disparities.
- Medicare eligibility changes affect historical provider comparisons.
- Suppressed survey estimates and sampling uncertainty must be considered.
- Demographic comparisons are descriptive rather than individual-level statistical comparisons.
- Access Gap Scores represent relative rankings rather than absolute percentages of unmet need.
- Unusual billing patterns require additional investigation before conclusions can be drawn.

## Future Improvements

- Incorporate more recent behavioral health survey data.
- Extend analysis to additional insurance populations.
- Investigate county-level access disparities.
- Evaluate potential confounding variables.
- Incorporate survey weighting and uncertainty into expanded analyses.
- Gather stakeholder feedback to improve reporting effectiveness.
- Automate recurring data refreshes and validation.
- Extend analytical reporting to support longitudinal healthcare outcomes research.



