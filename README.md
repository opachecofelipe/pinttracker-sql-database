# PintTracker: A Price-Monitoring Database for Dublin Pubs

A relational database designed and implemented in **MySQL** for a fictional startup, "PintPoint", that helps locals and tourists compare drink prices (especially Guinness) across Dublin pubs. Users submit price reports, and the database supports questions about pricing, data quality and user engagement.

> **Context:** group assignment (team of three) from the Higher Diploma in Science in Data Analytics (NFQ Level 8) at City College Dublin, Data Modelling module. The data is **sample data** written for the assignment: pub names and addresses are real public information, but prices, users and reports are illustrative. User emails have been replaced with placeholders.

## What this project shows

- Conceptual and logical design: entities, keys, cardinalities and business rules
- A schema in **3NF** with primary keys, foreign keys, `UNIQUE`, `CHECK` and `NOT NULL` constraints
- Sample data: 22 pubs, 32 beverages in 8 categories, 16 users and 66 price reports
- Five business questions answered in SQL using multi-table `JOIN`s, aggregation (`AVG`, `MIN`, `MAX`, `COUNT`), `GROUP BY`, `HAVING` and ordering

## Entity-relationship diagram

![ER diagram](docs/er_diagram.png)

## Core design decisions

| Rule | How it is implemented |
|---|---|
| A user can submit many price reports; each report belongs to one user | 1:N `Users` → `Price_Reports` |
| A pub sells many beverages and a beverage is sold in many pubs | M:N resolved by the `Price_Reports` table |
| Every report must have a price and a timestamp | `NOT NULL`, plus `CHECK (Price > 0)` |
| A pub is uniquely identified by its Eircode | `UNIQUE` on `Pub_Eircode` |
| Each beverage belongs to exactly one category | `NOT NULL` foreign key to `Categories` |
| History is kept, never overwritten | Reports are inserted, not updated; each has `Reported_At` |

## Repository structure

| Path | Content |
|---|---|
| `sql/01_schema.sql` | `CREATE TABLE` statements and constraints |
| `sql/02_sample_data.sql` | `INSERT` statements for all tables |
| `sql/03_business_questions.sql` | The five analytical queries |
| `docs/er_diagram.png` | Entity-relationship diagram |

## Run it

```sql
SOURCE sql/01_schema.sql;
SOURCE sql/02_sample_data.sql;
SOURCE sql/03_business_questions.sql;
```

The scripts are written for MySQL. I checked the sample data and queries against the figures in my assignment report using a SQLite copy (22 pubs, 32 beverages, 66 reports; query row counts match).

## Business questions and what the sample data shows

1. **Which pubs serve Guinness, and at what validated price?** All 22 pubs have a validated Guinness price.
2. **Average, minimum and maximum price per category.** Cocktails are the most expensive category (average EUR 13.14).
3. **Average Guinness price per pub, cheapest first.** Ranks all 22 pubs.
4. **Which users have 3 or more validated reports?** 14 of the 16 users.
5. **Which users qualify for a VIP campaign (4+ validated reports and reputation above 4.0)?** 9 of the 16 users.

With one validated report per pub per beverage in most cases, these are demonstrations of the method, not market conclusions.

## Tools

MySQL, MySQL Workbench (ER modelling), SQL.
