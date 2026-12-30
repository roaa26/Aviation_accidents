# Aviation Accidents Analysis

> An interactive Power BI dashboard analysing 26 years of aviation accidents (NTSB, 1982–2007) to show when, how and why accidents happen, and what makes them fatal.

---

## Project Name

**Aviation Accidents Analysis**

## Project Idea

Aviation safety data is large and hard to read in raw form. This project cleans the NTSB accident data (about 62,000 events from about 149 countries, 1982–2007) and turns it into a six-page Power BI dashboard that answers one question:

**When, how and why do accidents happen, and what makes an accident fatal?**

The dashboard covers:

| Page | What it shows |
|---|---|
| Home | Project title, team and navigation |
| Overview | Total events, fatal rate, yearly trend, monthly pattern, states table |
| Aircraft | Top manufacturers, engine type, number of engines |
| Models | Most involved model families with photos (Cessna 172, Piper PA-28, Cessna 150, Cessna 152, Piper PA-18) |
| Conditions | Phase of flight, weather (VMC / IMC), purpose of flight |
| Injuries & Damage | Injury severity, aircraft damage, fatalities by phase |

### Key findings

- About 1 in 5 events (19.41%) was fatal.
- Accidents peak in summer (July) and are lowest in winter (December).
- Light piston, single-engine aircraft (mainly Cessna and Piper) account for most events, because they are the most used, not necessarily the most dangerous.
- **Maneuvering** is the most dangerous phase of flight (38.71% fatal); **Landing** is the safest (about 1.8%).
- Bad weather (IMC) is rare but about 4 times more deadly than good weather (57.9% vs about 15.5% fatal).

## Team Members

| # | Name | Role |
|---|---|---|
| 1 | Roaa Adel El-Sayed Ali | Team Leader |
| 2 | Radwa Hamdy Abdel Hafiz | Team Member |
| 3 | Raghda Mohamed Hassan Mohamed | Team Member |
| 4 | Fady Ibrahim Sarofim Hanna | Team Member |
| 5 | Rogina Rizk Mikhael | Team Member |
| 6 | Mohamed Amin Selim Amin | Team Member |

## Work Plan

| Phase | Tasks |
|---|---|
| 1. Data understanding | Review the NTSB dataset, columns and quality issues |
| 2. Data cleaning | Python (Jupyter): cleaning and exploration of the raw data. Power Query: remove duplicates, standardise names, handle missing values, create the Model Family column |
| 2b. SQL analysis | Load the cleaned data into SQL, write business queries and export the results |
| 3. Data modelling | Build relationships (date table, Models table with photos), create DAX measures |
| 4. Dashboard design | Dark/orange visual identity, six pages, navigation and filter pop-up |
| 5. Analysis and insights | Extract findings per page, check numbers against the data |
| 5b. Tableau dashboard | Build a second dashboard in Tableau for comparison |
| 6. Review and delivery | Fix issues, build the infographic, prepare the presentation |

## Roles & Responsibilities

| Role | Responsibility |
|---|---|
| Team Leader | Coordination, task distribution, final review |
| Python | Data cleaning and exploratory analysis in Jupyter notebooks |
| SQL | Data migration, business queries and result export |
| Data Cleaning | Power Query cleaning and transformations |
| Data Modelling / DAX | Relationships and measures |
| Power BI Dashboard | Page layouts, visuals, formatting |
| Tableau Dashboard | Tableau workbook and dashboard |
| Analysis | Insights and findings per page |
| Documentation & Presentation | README, infographic, presentation |

## KPIs

| KPI | Value |
|---|---|
| Total accident events | ~62,000 |
| Countries covered | 149 |
| Years covered | 1982 – 2007 |
| Fatal accident rate | 19.41% |
| Total fatal injuries | ~33,300 |
| IMC fatal rate | 57.9% |
| Highest-risk phase | Maneuvering (38.71%) |

Tools: Excel, Python (Jupyter), SQL, Power Query, DAX, Power BI, Tableau.

## Instructor

**Eng. Karim Bakly**
Track: Professional Data Analysis (DEPI)

## Project Files

**Project link (Google Drive):**[ https://drive.google.com/file/d/1yRV0psWb4DJbiVw4IgCMQKPwDd-op3hr/view?usp=drive_link](https://drive.google.com/drive/folders/1Ye3WHcr6jFjUZIgmC_6QnuUib5wZra_k?usp=drive_link)

**Dataset (Kaggle):** https://www.kaggle.com/datasets/prathamsharma123/aviation-accidents-and-incidents-ntsb-faa-waas

The repository is organised by tool:

| Folder | Contents |
|---|---|
| `Aviation_Accidents(Python)` | `aviation accidents project (2).ipynb` (data cleaning and exploration), `clean accidents.xlsx` (cleaned data), `Dataset.txt` (dataset description) |
| `Aviation_Accidents(Sql)` | `Business_Queries.sql` (business questions), `Data_Migration.ipynb` (loading the data into SQL), `Sql_Queries_export.ipynb` and `Aviation_SQL_Results.xlsx` (query results), `Aviation_Cleaned_Data (1).xlsx` (cleaned data) |
| `Aviation_Accidents(Powerbi dashboard)` | `Aviation_Accidents.pbix` (the dashboard), `Aircraft_Models (2).xlsx` (Models table with photo links), `states_flags (1).csv` (state flags), background image and icons used in the report |
| `Aviation Accident Analysis (Tableau Dashboard)` | Tableau workbook (`.twbx`), dashboard screenshot (`.PNG`) and `Flags` images |
| Repository root | `hero_*.jpg` aircraft photos used by the Power BI Models page (their links point to these files, so please do not move them), `README.md` |

> Note: the Power BI file keeps an embedded copy of the data, so there is no need to refresh it.

**Data source:** National Transportation Safety Board (NTSB), aviation accident database.
