# Little Lemon Database – Peer-Graded Assignment

This starter project is organized around the requirements you shared:
MySQL database design, five stored procedures, a Python–MySQL client,
Tableau analysis using the provided Excel workbook, and GitHub submission.

## Folder contents
- `sql/little_lemon.sql` – database tables and five stored procedures.
- `python/app.py` – Python client that connects to MySQL and calls procedures.
- `requirements.txt` – Python dependencies.
- `.env.example` – example database connection settings.
- `docs/ER_Diagram.md` – Mermaid ER diagram source.
- `tableau/Tableau_Instructions.md` – worksheet/dashboard plan based on the actual Excel columns.
- `LittleLemon_data.xlsx` – supplied Tableau dataset.

## 1. Create the MySQL database
1. Open MySQL Workbench and connect to your local MySQL server.
2. Open `sql/little_lemon.sql`.
3. Execute the complete script.
4. In the Schemas panel, refresh and confirm that `little_lemon` appears.
5. Expand `little_lemon` and check `Customers`, `Bookings`, and `OrderSummary`.
6. Under Stored Procedures, confirm the five procedures are present.

The script uses MySQL 8 syntax. It creates sample customer and order-summary
rows so that you can test the procedures immediately.

## 2. Set up the Python client
Open Terminal in this project folder and run:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
```

Edit `.env` and enter your own MySQL password. Do not upload `.env` to GitHub.
Then run:

```bash
python python/app.py
```

Choose option 1 to test `GetMaxQuantity()` or option 2 to check a booking.

## 3. Test the stored procedures
Run these individually in MySQL Workbench:

```sql
USE little_lemon;
CALL GetMaxQuantity();
CALL ManageBooking(1);
CALL AddBooking(201, 1, '2026-12-30', 5);
CALL UpdateBooking(201, '2027-01-02');
CALL CancelBooking(201);
```

For repeat tests, choose a new booking ID or remove the test row first.

## 4. Tableau
Open `tableau/Tableau_Instructions.md`. Connect Tableau to
`LittleLemon_data.xlsx` and use the `Orders` sheet. Build the suggested
worksheets and dashboard, then save your Tableau workbook (`.twb` or `.twbx`)
inside the `tableau` folder.

## 5. GitHub submission
Create a new public repository named `little-lemon-database` (unless your
instructor specifies private). Upload this project folder, including your
Tableau workbook and genuine screenshots after you create them. Do not upload
`.env`, passwords, or other credentials.

A real repository URL is available only after you create/publish the repository.
The URL will look like `https://github.com/YOUR-USERNAME/little-lemon-database`.

## Notes / items to complete before submission
- The SQL is a clear starter implementation based on the requirements you
  shared; compare procedure parameter requirements with your course's exact
  rubric before final submission.
- Create and add screenshots from your own MySQL Workbench and Tableau runs.
- Save the completed Tableau workbook in `tableau/`.
- The Excel dataset describes orders, not restaurant booking records; it is
  used for Tableau analysis and is not automatically inserted into the booking
  database.
