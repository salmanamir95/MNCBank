# Database Rules

Rules that apply to the whole database.

## Every table must be written with its schema

Write `core.customer`, not `customer`. This makes clear which schema a table belongs to, and will matter more once other modules have their own schemas.

| | |
|---|---|
| **Script** | `DB rules/require_schema_name.sql` |
| **How it works** | It empties the database's `search_path`, the list of schemas PostgreSQL searches when none is given |
| **Result** | `customer` gives a "relation does not exist" error. `core.customer` works |
| **Applies to** | New connections only. Reconnect after running it |
| **Limits** | It is a default setting. A user can still change `search_path` in their own session |
| **Status in `bank`** | Not confirmed as active |

To check it, reconnect and run `SHOW search_path;`. The result should be empty (`""`). The script also contains the command that undoes it.

## No keys or constraints for now

The project currently has no primary keys, foreign keys, unique rules, checks, triggers or indexes. This was decided to keep the design easy to change. Until they are added, the database accepts:

- duplicate rows, including a data script that is run twice
- empty values in any column
- codes that do not exist in their lookup table
- a customer with two customer types

## Required columns

Every table must have `sr_no`, `maker_id`, `maker_dt_stamp`, `checker_id` and `checker_dt_stamp`. They are explained in the [documentation start page](../../README.md).
