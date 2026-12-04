# Database setup and upgrade with pgAdmin

Everything here is copy and paste into pgAdmin's **Query Tool**. All files are in
`db/pgadmin/`.

## Which path do I need?

| Your situation | Follow |
| --- | --- |
| New server, no CMS database yet | **Path A** |
| CMS database exists and is at migration 020 | **Path B** |
| Not sure | [Check first](#check-first) |
| You want to copy the content you typed into another database | [Path C](#path-c-move-your-existing-content) |

## How to paste and run a file

1. Open the `.sql` file in VS Code. Press **Ctrl+A**, then **Ctrl+C**.
2. In pgAdmin, right-click the database named in the step → **Query Tool**.
3. Press **Ctrl+V**. Click once in the editor so **nothing is selected**
   (pgAdmin runs only the selected text when there is a selection).
4. Press **F5**.
5. Read the **Messages** tab. `NOTICE` lines are fine. A line starting with
   `ERROR` is not.

**If you get an error:** run `ROLLBACK;` on its own. The two large scripts are a
single transaction, so nothing from them has been applied. Fix the cause (see
[Errors](#errors)) and paste the whole file again.

---

## Check first

Right-click the `sbi_cms` database → Query Tool, and run:

```sql
SELECT filename, applied_at
  FROM cms.schema_migrations
 ORDER BY filename;
```

| Result | Meaning |
| --- | --- |
| `relation "cms.schema_migrations" does not exist` | Empty database. Path A, step 3. |
| Last row is `020_seo_files.sql` | Path B. |
| Last row is `024_hide_pricing_sticky.sql` | Up to date. Nothing to run. |
| Last row is anything else | See [Other starting points](#other-starting-points). |

---

## Path A: new server

**Back up first** if the server has anything on it you care about.

### Step 1: create the two roles

| | |
| --- | --- |
| Query Tool on | `postgres` database |
| Logged in as | `postgres` |
| File | `db/pgadmin/1_roles.sql` |

Before pressing F5, replace `REPLACE_WITH_OWNER_PASSWORD` and
`REPLACE_WITH_API_PASSWORD` with two **different** passwords. Keep both. Do not
save the file with real passwords in it.

| Role | Used by |
| --- | --- |
| `sbi_cms` | Owns the tables and functions. Used for migrations. |
| `sbi_cms_api` | The running backend. Can call functions only. |

If a role already exists, the script leaves it and its password unchanged.

### Step 2: create the database

| | |
| --- | --- |
| Query Tool on | `postgres` database |
| File | `db/pgadmin/2_create_database.sql` |

It is one statement and must be run alone. `database "sbi_cms" already exists`
means this step is already done.

Then right-click **Databases** → **Refresh**.

### Step 3: tables, functions and starting content

| | |
| --- | --- |
| Query Tool on | **`sbi_cms`** database (open a new Query Tool) |
| File | `db/pgadmin/3_new_database_full.sql` |

The file is about 9,000 lines. Paste all of it. At the end, **Data Output**
shows the number of migrations applied and the latest one: `24` and
`024_hide_pricing_sticky.sql`.

This loads the **starting content** from the code. It does not include anything
typed into the dashboard on another machine. For that, use Path C instead of
this step.

### Step 4: create a sign-in

This script deliberately creates **no user**.

- **Real server:** from a machine that has the code and can reach the database,
  set `DATABASE_URL` in `.env.local` to the `sbi_cms` role, then run
  `npm run db:create-admin`. pgAdmin cannot do this step, because the password
  has to be hashed by the application.
- **Your own development machine only:** paste `db/seeds/003_dev_admin.sql` into
  the `sbi_cms` Query Tool. It creates user `16191` with password `16191`.
  **Never run it on a shared or public server.**

Then go to [Connect the backend](#connect-the-backend).

---

## Path B: upgrade an existing database from 020

### 1. Back up

Right-click `sbi_cms` → **Backup…** → Format **Custom** → choose a file name →
**Backup**.

### 2. Run the upgrade

| | |
| --- | --- |
| Query Tool on | `sbi_cms` database |
| File | `db/pgadmin/upgrade_020_to_024.sql` |

At the end, **Data Output** shows `024_hide_pricing_sticky.sql` as the latest.

It changes tables and functions only. No content seeds run, so what your editors
typed is not reset. One intended change: if a news story was marked as the lead,
it moves to the top of the list, because list order is now the ranking.

| Migration | What it does |
| --- | --- |
| `021_brd_sprint1` | Four-card rule, "open in new window", automatic report date, news ranking, shared Stop Scrolling, removes Market Pulse and IPOs from the CMS |
| `022_seo_file_limit` | At most 3 XML files |
| `023_sector_sprint2` | Hides the Sector page until Sprint 2 |
| `024_hide_pricing_sticky` | Hides Pricing and Sticky Nudge, which the Sprint 1 BRD does not cover |

### 3. Update and restart the applications

Deploy the matching `cms-backend` and `cms-website` code, then restart both.
The old backend does not know the new fields.

---

## Connect the backend

In `cms-backend/.env`, connect as the **API role**:

```ini
DATABASE_URL=postgres://sbi_cms_api:API_PASSWORD@localhost:5432/sbi_cms
CMS_DEV_BYPASS_AUTH=
```

In `cms-website/.env.local` (used only by `npm run db:*`):

```ini
DATABASE_URL=postgres://sbi_cms:OWNER_PASSWORD@localhost:5432/sbi_cms
```

If a password contains `@ : / # ?`, percent-encode it (`@` becomes `%40`).

Keep `CMS_DEV_BYPASS_AUTH` empty on any shared or public server.

### The database has no `sbi_cms_api` role yet

This is the case when a database was set up before the API role existed.

1. On `postgres`: run `db/pgadmin/1_roles.sql` (it creates only what is
   missing).
2. On `sbi_cms`: run `db/grant-api-role.sql`.
3. On `sbi_cms`: run
   `GRANT CONNECT ON DATABASE sbi_cms TO sbi_cms_api;`

---

## Verify

On the `sbi_cms` database:

```sql
-- 13 home sections
SELECT jsonb_array_length(cms.public_page_payload('home') -> 'sections') AS home_sections;

-- NULL: Sector is Sprint 2
SELECT cms.public_page_payload('sector') AS sector;

-- false, then true: the API role can call functions but not read tables
SELECT has_table_privilege('sbi_cms_api', 'cms.faq_items', 'SELECT')  AS api_reads_tables,
       has_function_privilege('sbi_cms_api', 'cms.public_page_payload(text)', 'EXECUTE') AS api_calls_functions;
```

The section count is for the starting content. It is lower if someone has
switched home sections off.

---

## Path C: move your existing content

Use this to copy a database **with** everything edited in the dashboard. pgAdmin's
own backup does it. This route has not been test-run as part of these scripts.

1. **Source:** bring it up to date first (Path B).
2. **Source:** right-click `sbi_cms` → **Backup…** → Format **Custom** → Backup.
3. **Target:** do Path A steps 1 and 2. **Skip step 3**: the database must be
   empty.
4. **Target:** right-click `sbi_cms` → **Restore…** → choose the file →
   **Restore**.
5. **Target:** in the `sbi_cms` Query Tool run `db/grant-api-role.sql`, then
   `GRANT CONNECT ON DATABASE sbi_cms TO sbi_cms_api;`
6. **Copy the uploaded files.** Images uploaded through the dashboard are files
   on disk, not database rows. Copy `cms-website/public/uploads/` to the same
   place on the target.

The backup includes user accounts. If the source has the `16191` development
user, remove or disable it on the target.

---

## Errors

| Message | Cause and fix |
| --- | --- |
| `current transaction is aborted` | An earlier statement failed. Run `ROLLBACK;`, then look at the first error. |
| `CREATE DATABASE cannot run inside a transaction block` | Step 2 was run together with other text. Run that one statement alone. |
| `This database is already set up` | You ran the full install on an existing database. Use Path B. |
| `This script needs a database already at 020` | The database is behind. See below. |
| `Some migrations after 020 are already applied` | Part or all of the upgrade is already there. Check first. |
| `role "sbi_cms" does not exist` | Run step 1. If your owner role has another name, change it in the `SET LOCAL ROLE` line near the top of the script. |
| `must be owner of ...` | Objects belong to a different role. Find it with the query below and put that name in the `SET LOCAL ROLE` line. |
| `syntax error at or near "\"` | You pasted `db/setup.sql`, which only works in `psql`. Use the files in `db/pgadmin/`. |

```sql
SELECT tableowner, count(*) FROM pg_tables WHERE schemaname = 'cms' GROUP BY 1;
```

---

## Other starting points

For a database at another migration, for example 015, build its upgrade script:

```bash
node scripts/build-pgadmin.mjs --from 015
```

This writes `db/pgadmin/upgrade_015_to_024.sql`. Paste it like Path B. Only the
020 upgrade has been test-run, so back up before running any other.

## When migrations change later

The two large scripts are generated from `db/migrations/` and `db/seeds/`. After
adding a migration, do not edit them. Run:

```bash
node scripts/build-pgadmin.mjs --from 023          # new upgrade script and full install
node scripts/build-pgadmin.mjs --from 023 --check  # fails if those files are stale
```

If you use `npm run db:migrate` instead of pgAdmin, it works on the same
database: both record what has run in `cms.schema_migrations`.
