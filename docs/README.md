# Simple Bank: Documentation

Simple Bank is a PostgreSQL database for a multinational bank, with the most detailed coverage for Pakistan. It currently holds the bank's locations, branches, customer classification and test customers. The account tables are scripted, but there are no accounts or transactions yet.

## Where to look

| Topic | Document |
|---|---|
| Countries, regions and cities | [location.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/location/location.md) |
| Currencies and their decimal places | [currency.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/location/currency.md) |
| Branches | [branch.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/branch/branch.md) |
| Customers, and how types and sub types are linked to them | [customer.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/customer/customer.md) |
| Salutations, genders and identity documents | [customer_lookup.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/customer/customer_lookup.md) |
| The 40 customer types, defined | [customer_category.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/customer/customer_category.md) |
| The 1,600 customer sub types, defined | [customer_sub_type.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/customer/customer_sub_type.md) |
| Accounts, and how they are linked to customers | [account.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/account/account.md) |
| The 15 account categories, defined | [account_category.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/account/account_category.md) |
| Format rules, such as the shape of an identity number | [regex.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/rules/regex.md) |
| Database-wide rules | [database.md](05_DATABASE_ADMINISTRATION/01_Governance_and_Standards/database.md) |
| The folder structure, and which folder a document belongs in | [documentation_structure.md](00_IT_GOVERNANCE/08_Document_Control_and_Templates/documentation_structure.md) |
| Status, run order, known limits and open decisions | [project_progress.md](project_progress.md) |

## Key terms

| Term | Meaning |
|---|---|
| Schema | A named group of tables. Every table so far is in `core` |
| Main table | Holds the bank's own records, such as customers and branches |
| Lookup table | Holds a fixed list of codes and their meaning, such as countries |
| Map table | Links records from other tables, such as a customer and their sub types |
| Code | A short value that stands for a longer one, such as `PK` for Pakistan |
| CIF number | Customer Information File number. It identifies one customer |
| Customer type | The broad kind of customer, also called Level 1 or L1. Each customer has one |
| Customer sub type | A narrower group inside a type, also called Level 2 or L2. A customer can have several |
| Account category | The broad kind of account, such as Current or Savings. Also called Level 1 or L1 |
| Maker | The person or system that entered a row |
| Checker | The person or system that approved it |
| Reference data | Real lists the bank needs in every environment |
| Test data | Made-up records for development. Never load them into a live system |

## Columns in every table

These five columns are in all 16 tables, so the other documents do not repeat them.

| Column | Type | Meaning |
|---|---|---|
| `sr_no` | bigint | Serial number of the row. Supplied by the script, not generated |
| `maker_id` | varchar(20) | Who entered the row |
| `maker_dt_stamp` | timestamptz | When it was entered |
| `checker_id` | varchar(20) | Who approved the row |
| `checker_dt_stamp` | timestamptz | When it was approved |

Maker and checker separate entering a record from approving it, which is a common control in banks. All rows loaded so far use `SYSTEM` for both.

## How the tables fit together

```
country ── region ── city
   │          │        │
   └──────────┴────────┴──── address of ──── branch
                       │                       │
                       └──── address of ──── customer ──── salutation, gender, identity_type
                                               │
                                      customer_type_map
                                               │
                         customer_type ── customer_sub_type

customer ──┐
branch ────┼── account ── account_category
currency ──┘

identity_type ── regex_rule ── regex_tag
```

The lines show matching codes. **The database does not enforce them yet**, because the project has no keys or constraints for now. It would accept a customer in a country that does not exist.

## Design choices

- **Main tables store codes, not names.** A name is written once in its lookup table, so a correction is made in one place.
- **Values are not hardcoded.** Procedures, functions and queries read them from the tables.
- **One script per job.** Each table has one create script and one populate script.
- **Real and made-up data are kept apart**, in the `reference` and `test` folders.
