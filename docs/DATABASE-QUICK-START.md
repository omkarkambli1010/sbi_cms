# Database quick start (pgAdmin)

How to set up the CMS database from scratch, using pgAdmin.

**Already have the `sbi_cms` database and it is up to date?** You do not need
this. For an older database, or if you are not sure, use the
[full guide](PGADMIN.md#check-first).

## Before you start

- PostgreSQL and pgAdmin are installed.
- You can sign in to pgAdmin as the `postgres` user.
- You have the `cms-website` project folder.

**To run code in pgAdmin:** right-click a database → **Query Tool** → paste the
code → press **F5**. First click once in the editor so that nothing is
highlighted, because pgAdmin runs only the highlighted text.

---

## Step 1: Create the two database users

Open a Query Tool on the **`postgres`** database. Paste this, **change the two
passwords**, then press **F5**.

```sql
DO $roles$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'sbi_cms') THEN
    CREATE ROLE sbi_cms LOGIN PASSWORD 'REPLACE_WITH_OWNER_PASSWORD';
  END IF;

  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'sbi_cms_api') THEN
    CREATE ROLE sbi_cms_api LOGIN PASSWORD 'REPLACE_WITH_API_PASSWORD'
      NOSUPERUSER NOCREATEDB NOCREATEROLE;
  END IF;
END
$roles$;
```

| User | What it is for |
| --- | --- |
| `sbi_cms` | The owner. Used to set up and update the database. |
| `sbi_cms_api` | What the app uses day to day, with limited access. |

Write both passwords down somewhere safe. Do not type real passwords into this
document. If a user already exists, its password does not change.

## Step 2: Create an empty database

In the same window, delete everything. Paste **only this line** and press **F5**.

```sql
CREATE DATABASE sbi_cms OWNER sbi_cms ENCODING 'UTF8';
```

Then right-click **Databases** → **Refresh**. You should see `sbi_cms`.

## Step 3: Create the tables, functions and starting content

This code is about 9,000 lines long, so you open it as a file.

1. Right-click the new **`sbi_cms`** database → **Query Tool**. Check that it is
   this database, not `postgres`.
2. Click the **folder icon (Open File)** at the top.
3. Choose
   [`db/pgadmin/3_new_database_full.sql`](../db/pgadmin/3_new_database_full.sql)
   from the project folder.
4. Click once in the editor, then press **F5**.

✅ **It worked** if the results show `23` and `023_sector_sprint2.sql`.

## Step 4: Add a test login (your own computer only)

> ⚠️ **Never do this on a live or shared server.** Anyone could guess this
> password.

In the **`sbi_cms`** Query Tool, open
[`db/seeds/003_dev_admin.sql`](../db/seeds/003_dev_admin.sql) with the folder
icon and press **F5**.

| Username | Password |
| --- | --- |
| `16191` | `16191` |

**For a live or shared server**, skip the code above. In the project folder, set
`DATABASE_URL` in `.env.local` to use the `sbi_cms` user, then run
`npm run db:create-admin`.

## Step 5: Connect the app

In `cms-backend/.env`, set this line using the **second password** from step 1
(the `sbi_cms_api` one):

```ini
DATABASE_URL=postgres://sbi_cms_api:YOUR_API_PASSWORD@localhost:5432/sbi_cms
```

- If the database is on another computer, replace `localhost` with its address.
- If the password contains `@`, write it as `%40`. Write `:` as `%3A`, `/` as
  `%2F`, `#` as `%23` and `?` as `%3F`.
- Leave `CMS_DEV_BYPASS_AUTH=` empty, so that the app asks for a login.

Restart the backend. From the `cms-backend` folder:

```bash
go run ./cmd/server
```

> **Note:** the login screen's sign-in call is currently switched off in the code
> for temporary testing. To use a username and password again, restore the
> `await api.post("/api/auth/login", …)` line in
> `src/app/login/LoginForm.tsx`.

---

## If something goes wrong

| You see | What to do |
| --- | --- |
| `database "sbi_cms" already exists` at step 2 | Skip step 2. Run step 3 only if that database is empty. |
| `This database is already set up` | Do not run step 3 again. For an older database, see [Check first](PGADMIN.md#check-first). |
| `current transaction is aborted` | Run `ROLLBACK;` by itself, then find the first error. |
| Any other error during step 3 | Run `ROLLBACK;` and note the first error message. Nothing from step 3 is saved. |

## What you get, and what you do not

You get the **starting content** that comes with the code.

You do **not** get changes made in the dashboard on another computer, or
uploaded images. To move those too, follow
[Path C in the full guide](PGADMIN.md#path-c-move-your-existing-content)
instead of steps 3 and 4. Path C has not been tested.
