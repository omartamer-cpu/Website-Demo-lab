# Lab 5 - Complex Queries in SQL (Part II)

Group members: <names and IDs>

## Requirements
- MySQL Server and client 8.0.31 or newer (INTERSECT and EXCEPT require this version).
- Python 3 and pip.

## 1. Create the library database
Open Command Prompt (CMD) in this folder. Start MySQL Server, then run:

```cmd
mysql -u root -p < problem2_DDL.sql
mysql -u root -p < problem2_DML.sql
mysql -u root -p < problem2_Queries.sql
```

The DDL drops and recreates `library`, so back up any existing data before running it. Enter your MySQL password when asked. If `mysql` is not recognized, add the MySQL bin folder to PATH or use its full executable path.

## 2. Start the existing Flask website (Windows CMD)

```cmd
cd website
python -m venv .venv
.venv\Scripts\activate
python -m pip install -r requirements.txt
copy .env.example .env
notepad .env
```

Set `DB_USER` and `DB_PASSWORD` to your local MySQL credentials, and replace `SECRET_KEY` with a private random value. Keep `.env` out of GitHub. Save it and run:

```cmd
python app.py
```

Open http://127.0.0.1:5001/lab5 in your browser. The Lab 5 pages do not require login or the older registration database. The Lab 4 pages are still at http://127.0.0.1:5001/lab4. Older Lab 2/3 login and library features require their original databases.

## 3. Lab 5 pages
- F2.1: Above the average (scalar subquery).
- F2.2: Never borrowed (NOT EXISTS).
- F2.3: Best of the category (correlated subqueries).
- F2.4: Active members (derived table and EXISTS).
- F2.5: Reviews (LEFT JOIN, CASE, COALESCE, HAVING).
- F2.6: Countries and people (UNION, INTERSECT, EXCEPT, UNION ALL).

Bonus: `book_details` is created in `problem2_DDL.sql` and used in every F2.1 and F2.3 query, both in the website and in `problem2_Queries.sql`.

## Expected checks using the seed data
- 10 books, 5 members, 12 loans, 10 reviews; 7 base tables plus one view.
- F2.1: library average price 18.70; 5 books above it.
- F2.2: book IDs 3, 5, 10 and member ID 5; same as Lab 4 LEFT JOIN results.
- F2.3: Sugar Street, On Pre-Islamic Poetry, Cosmos are the category maxima.
- F2.4: average 2.40 loans per member; Ali Samy (4), Karim Nader (3), Mona Adel (3).
- F2.5: all four labels appear; books with no reviews have average 0. All-review average is 3.60.
- F2.6: shared countries Egypt and UK; author-only countries Japan and USA.

## Submission
This folder contains Part II only. Add your group's names/IDs, rename the submission folder to `lab5-<student-id>`, and combine it with the independently completed Part I files if submitting the full assignment. Do not upload `.env`, `.venv`, or session files.
