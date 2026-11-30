# Cyclistic Bike-Share Case Study
![Cyclistic dashboard](dashboard.png)
Google Data Analytics Professional Certificate capstone: how do annual members and casual riders use bikes differently? Built with BigQuery SQL and Tableau Public.

**Dashboard:** https://public.tableau.com/app/profile/.26238062/viz/CyclisticCaseStudy_17958771904050/CyclisticHowDoAnnualMembersandCasualRidersUseBikesDifferently
**Full report:** [Cyclistic_Case_Study_Report.pdf](Cyclistic_Case_Study_Report.pdf)

## Business Task
Understand how annual members and casual riders use Cyclistic bikes differently, to design marketing strategies that convert casual riders into annual members.

## Data
- Source: Divvy trip data (- Source: Divvy trip data ([Divvy system data page](https://divvybikes.com/system-data)), used as a stand-in for Cyclistic data
- Period: Nov 2025 – Oct 2026 (12 monthly files)
- Size: 6,294,451 rows before cleaning, 6,226,983 after cleaning
- Raw data is not included because of its size

## Process
1. Uploaded 12 monthly files to BigQuery
2. Added `ride_length` and `day_of_week` columns
3. Fixed data types and ran a quality check
4. Merged tables and removed invalid rows: trips under 15 seconds (62,285), over 24 hours (5,155), duplicates (35); total 67,468 (1.07%)
5. Kept blank station names on purpose (about 21%, mostly bikes locked outside stations)

## Key Findings
- Members take 64.5% of rides; casual riders take 35.5%
- Casual riders ride longer: 17.6 vs 12.0 minutes on average
- Casual riders peak on weekends; members peak midweek
- Casual ridership peaks in summer (about 14x from January to July)
- Electric bikes account for 72% of rides (76% casual, 70% member)

## Recommendations
1. Time conversion campaigns for April to September
2. Target weekends with a weekend or seasonal membership
3. Promote membership benefits on longer rides and electric bikes

## Repository Structure
- `sql/`: BigQuery scripts (add columns, quality check, cleaning, analysis)
- `01_` to `05_` CSV files: query results used in Tableau

## Limitations
No rider IDs, one year of data only, trip purpose is inferred from usage patterns, and about 21% of trips have no station name.

## Tools
BigQuery (SQL), Tableau Public, GitHub
