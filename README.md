# Jio Hotstar Subscriber Retention Case Study

**Business Analysis Case Study Challenge | Day 14 of 15**
Author: Khushi Singh, Business Analyst

> Do subscribers leave Jio Hotstar after the cricket season? A Business Analyst case study from problem statement to UAT, with a data layer and a system analyst view.

## About this project
Many people subscribe to a streaming app for one big event, such as live IPL cricket, and may not renew when it ends. This case study treats post-season churn as a **hypothesis**, then shows how a Business Analyst would test it with data and turn the fix into requirements.

**Important notes**
- This is an independent learning case. It is **not** affiliated with Jio Hotstar, Reliance or Disney.
- It is based on public information and my own observation of the app's renewal (paywall) screen on 7 Dec 2026.
- The dataset in `data/` is **synthetic and illustrative**. It is not Jio Hotstar's real data.
- Items marked *assumption, to be validated* were not verified.

## Skills demonstrated
Stakeholder analysis | Requirements elicitation | As-Is and To-Be process analysis | Root cause analysis (5 Whys) | Gap analysis | SQL (CTE, join, aggregation) | BRD and FRD | System flow (system analyst view) | User stories and acceptance criteria | Business rules | UAT planning

## Folder structure
```
.
├── README.md
├── assets/
│   └── Day14_JioHotstar_Retention_Case_Study.pdf   (LinkedIn carousel)
├── docs/
│   ├── 01_business_context.md
│   ├── 02_problem_statement.md
│   ├── 03_stakeholder_analysis.md
│   ├── 04_elicitation_questions.md
│   ├── 05_as_is_process.md
│   ├── 06_root_cause_and_gap_analysis.md
│   ├── 07_1_BRD.md
│   ├── 07_2_FRD.md
│   ├── 08_to_be_process.md
│   ├── 09_user_stories_and_acceptance_criteria.md
│   ├── 10_business_rules_and_UAT.md
│   └── system_flow_system_analyst_view.md
├── data/
│   ├── subscriptions.csv      (synthetic, 1,000 rows)
│   └── viewers.csv            (synthetic, 1,000 rows)
└── sql/
    ├── churn_by_viewer_type.sql
    └── churn_by_plan.sql
```

## Key finding
The renewal screen is the same for every subscriber. It shows plans and prices only, and nothing about the show or episode the viewer was watching. The proposed fix is a personalised reminder and renewal screen built around the viewer's unfinished show.

## How to run the SQL
Load `data/subscriptions.csv` and `data/viewers.csv` into any SQL database (tables `subscriptions` and `viewers`), then run the files in `sql/`.
Note: in the sample data, plan type was assigned at random, so `churn_by_plan.sql` is a template for the real analysis and shows no meaningful difference.

## Sample result (synthetic data)
| Viewer type | Expiring users | Churned | Churn % |
|---|---|---|---|
| Cricket-only | 400 | 248 | 62.0 |
| Mixed | 350 | 119 | 34.0 |
| Series and movie | 250 | 45 | 18.0 |

## Connect
LinkedIn: https://www.linkedin.com/in/khushi-singh-95017427a/
