# Patient Support Community & Health Resource Platform

CS 5200 Final Project, Fall 2026
Group **ZhaparovNYesmakhanbetA**: Nurlan Zhaparov, Ayaulym Yesmakhanbet

A web app where people with similar health concerns can join communities, start discussions,
reply to each other, and share helpful resources. Moderators review reports about content and
manage communities. The home page also recommends communities with a k-nearest-neighbors model.

**Demo video:** https://youtu.be/MA36YxBuVAg

**Backup video:** https://youtu.be/Q1x8IqSz8d8

---

## Quick start (about 5 minutes)

### Step 0. Install the software (skip if you already have it)

| Software | Version | Download |
|---|---|---|
| Python | 3.10 or newer | https://www.python.org/downloads/ |
| MySQL Community Server | 8.0.16 or newer | https://dev.mysql.com/downloads/mysql/ |
| MySQL Workbench | 8.0 or newer | https://dev.mysql.com/downloads/workbench/ |

Make sure the MySQL server is running. On macOS: System Settings > MySQL > Start MySQL Server.

### Step 1. Load the database

1. Open **MySQL Workbench** and connect to your local server.
2. Click **File > Open SQL Script** and choose `patient_support_dump.sql` from this folder.
3. Click the **first lightning button** (Execute) to run the whole file.
4. Wait until it finishes. There should be no red errors. (Yellow warnings about `utf8mb3` are normal.)

This creates the `patient_support` database with all 12 tables, the sample data, and all
procedures, functions, triggers, and views. You do not need to create anything by hand.

### Step 2. Add your MySQL password

Open a terminal **inside this project folder** and run:

```bash
cp .env.example .env
```

(On Windows: `copy .env.example .env`)

Open the new `.env` file in any text editor and type your MySQL password after `DB_PASSWORD=`.
Example:

```
DB_PASSWORD=mypassword123
```

If your MySQL user is not `root` or your server is not on port `3306`, change those lines too.

### Step 3. Install the Python libraries

In the same terminal:

```bash
pip install -r requirements.txt
```

(On some Macs use `pip3` instead of `pip`.)

### Step 4. Start the app

```bash
python run.py
```

(On some Macs use `python3` instead of `python`.)

Open **http://127.0.0.1:5000** in your browser. To stop the app, press `Ctrl + C` in the terminal.

### Step 5. Log in

Every account in the sample data has the same password: **`Password123!`**

| Username | Role | What to try |
|---|---|---|
| `demo_member` | member | join a community, start a discussion, reply, share a resource, report a post, edit the profile |
| `demo_moderator` | moderator | everything above, plus the **Moderation** page, editing anyone's posts, archiving communities |

You can also create a new account with **Create account**.

---

## If something goes wrong

| Problem | What to do |
|---|---|
| `Address already in use` / port 5000 is busy | On macOS, turn off **AirPlay Receiver** in System Settings > General > AirDrop & Handoff. Or run the app on another port: `flask --app app run --port 5001` and open http://127.0.0.1:5001 |
| The page says **Database unavailable** | MySQL is not running, or the password in `.env` is wrong. |
| `Access denied for user 'root'@'localhost'` | The user or password in `.env` is wrong. |
| `Unknown database 'patient_support'` | Step 1 was skipped. Run `patient_support_dump.sql` in Workbench. |
| `ModuleNotFoundError: No module named ...` | Run Step 3 again. |
| The **Recommended for you** box is missing | Run `pip install numpy scikit-learn`. The rest of the app works without it. |

---

## What is in this folder

| File | What it is |
|---|---|
| `patient_support_dump.sql` | **The full database**: tables, sample data, procedures, functions, triggers, views. Use this in Step 1. |
| `schema.sql` | The 12 tables only (same as in the dump). |
| `programming_objects.sql` | Procedures, functions, triggers, and views (same as in the dump). |
| `generate_data.py` | Script that creates the mock data with Faker. |
| `evaluate_recommender.py` | Tests and tunes the kNN recommendation model. |
| `run.py` | Starts the web app. |
| `requirements.txt` | Python libraries. |
| `.env.example` | Template for your database settings. |
| `app/` | The Flask application: `db.py` (all database calls), `auth.py` (login and roles), `recommender.py` (kNN), `routes/` (one file per part of the site), `templates/` (HTML pages), `static/` (CSS). |
| `ZhaparovNYesmakhanbetA_final_report.pdf` | Our final report. |
| `logical_design_crows_foot.png`, `patient_support_model.mwb` | Logical design diagram and the MySQL Workbench model. |

---

## Optional scripts

**Reset the sample data** (clears all tables and creates fresh data):

```bash
python generate_data.py
```

It asks for your MySQL password. Anything you added in the app will be deleted.

**Test the recommendation model:**

```bash
python evaluate_recommender.py
python evaluate_recommender.py --tune
```

**Build the database without the dump:** run `schema.sql`, then `programming_objects.sql` in
Workbench, then `python generate_data.py`.
