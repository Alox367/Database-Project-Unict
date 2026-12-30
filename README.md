# TotallyWellness — Relational Database Project

Course project for **Databases** (9 credits), University of Catania:
design and SQL implementation of the information system of a
specialised fitness centre.

The system manages equipment, personalised courses, instructors,
subscriptions and performance monitoring. Every client has a
personalised training plan, and the database tracks individual
progress over time.

## Contents

| Path | Description |
| --- | --- |
| `DB_Project_60240.docx` | Project report (requirements analysis, conceptual/logical design) |
| `FILE_SQL_totallywellness/schemasql.sql` | Database definition: table creation |
| `FILE_SQL_totallywellness/datiprova.sql` | Sample data to populate the database |
| `FILE_SQL_totallywellness/triggers.sql` | Triggers for the scenarios defined during design |
| `FILE_SQL_totallywellness/operations.sql` | The operations defined during design, implemented in SQL |
| `FILE_SQL_totallywellness/altertrigger2.sql`, `altertrigger3.sql` | Test operations verifying the behaviour of two triggers |
| `FILE_SQL_totallywellness/relazioneprogetto_1000060240.pdf` | Project report (PDF) |
| `utility/` | E/R schema diagrams: skeleton schema, refinement steps and final schema |

## How to use

With a MySQL-compatible server running, create and populate the
database by executing the scripts in this order:

```sql
SOURCE FILE_SQL_totallywellness/schemasql.sql;
SOURCE FILE_SQL_totallywellness/datiprova.sql;
SOURCE FILE_SQL_totallywellness/triggers.sql;
```

Then run the queries in `operations.sql` to see the designed
operations in action. Code comments and the report are in Italian.

## Technologies

SQL (MySQL dialect): DDL, DML, triggers and integrity constraints,
designed from an E/R schema refined step by step (see `utility/`).

## Context

University coursework: the fitness centre and its data are fictional,
created to exercise database design from requirements to implementation.

## Author

**Alessio Agatino Virgillito** — Computer Science graduate (110/110 cum
laude, University of Catania, December 2026), MSc student in Computer
Science, Artificial Intelligence & Machine Learning (LM-18).
GitHub: [@Alox367](https://github.com/Alox367)
