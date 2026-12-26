# Simple Bank: Project Progress

**As of:** 26 December 2026

## 1. Summary

The project is at the database design stage. The `core` schema and sixteen tables are designed and scripted. Reference data is scripted for all ten lookup tables, and test data for `core.branch`, `core.customer` and `core.customer_type_map`.

| Area | Status |
|---|---|
| `core` schema | Scripted |
| Tables | 16 scripted: 3 main tables, 10 lookup tables, 1 map table, 2 rules tables |
| Reference data | All 10 lookup tables scripted |
| Format rules | `core.regex_rule` and `core.regex_tag` scripted, identity rules only |
| Test data | `core.branch`, `core.customer` and `core.customer_type_map` scripted |
| Schema name rule | Scripted |
| Customer types | 40 types scripted, listed in [customer_category.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/customer/customer_category.md) |
| Customer sub types | 1,600 scripted, 40 for each customer type. 38 of the 40 lists are drafts awaiting review |
| Account categories | 15 Level 1 categories scripted, listed in [account_category.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/account/account_category.md) |
| Accounts | `core.account` scripted, described in [account.md](05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/account/account.md). No account data yet |
| Database | 13 of the 16 tables created in `bank` and confirmed loaded. `account`, `account_category` and `currency` are not confirmed |
| Documentation | Every table, column and rule documented, starting at `docs/README.md` |
| Procedures | None yet |
| Keys, constraints, indexes, triggers | None, by project rule for now |

"Scripted" means the SQL file exists in the repository. Section 7 covers what is known about the database itself.

## 2. Repository

| Folder | Contents |
|---|---|
| `Schema` | `core.sql` |
| `Tables` | 16 table scripts, in `location` (4), `branch` (1), `customer` (7), `account` (2) and `rules` (2) |
| `Random data generator/reference` | 12 scripts of real lists, in `location` (4), `customer` (5), `account` (1) and `rules` (2) |
| `Random data generator/test` | 3 scripts of made-up data, in `branch` (1) and `customer` (2) |
| `DB rules` | `require_schema_name.sql` |
| `Procedures` | Empty |
| `docs` | Documentation, starting at [README.md](README.md), following the bank IT structure in [documentation_structure.md](00_IT_GOVERNANCE/08_Document_Control_and_Templates/documentation_structure.md) |

`CLAUDE.md` in the root folder holds the project's working rules and naming conventions, and says where new files go.

### Run order

For an empty database. Within a step, run the files in the order shown. Run each data script only once.

| Step | Folder | Files |
|---|---|---|
| 1 | `Schema` | `core.sql` |
| 2 | `DB rules` | `require_schema_name.sql` |
| 3 | `Tables` | All 16 files, in any order |
| 4 | `Random data generator/reference/location` | `populate_country`, `populate_region`, `populate_city`, `populate_currency` |
| 5 | `Random data generator/reference/rules` | `populate_regex_tag`, `populate_regex_rule` |
| 6 | `Random data generator/reference/customer` | `populate_salutation`, `populate_gender`, `populate_identity_type`, `populate_customer_type`, `populate_customer_sub_type` |
| 7 | `Random data generator/reference/account` | `populate_account_category` |
| 8 | `Random data generator/test/branch` | `populate_branch` |
| 9 | `Random data generator/test/customer` | `populate_customer`, `populate_customer_type_map` |

Steps 8 and 9 are test data only.

## 3. Design rules in force

- **Schemas:** shared tables go in `core`. Each future module gets its own schema.
- **Required columns:** every table has `sr_no`, `maker_id`, `maker_dt_stamp`, `checker_id` and `checker_dt_stamp`. These record who entered a row and who approved it.
- **No enforcement yet:** no keys, constraints, triggers or indexes until specified later.
- **Names:** short, clear and consistent. Lookup columns end in `_code` and `_desc` or `_name`.
- **Codes, not names:** main tables store codes, such as `PK`. The lookup table holds the full name.
- **No hardcoded values:** code reads values from the relevant table. New values are inserted into that table first.
- **Scripts stay current:** data changes go in the table's populate script, and column changes go in its create script.
- **Unique customer codes:** every customer type and sub type code is unique across both tables. A sub type cannot reuse a type code or another sub type's code. The database does not enforce this yet.
- **One type, several sub types:** a customer has exactly one customer type and can have several sub types. Every sub type must belong to that customer type. The database does not enforce this yet.
- **One CIF, many accounts:** a customer can have many accounts, and each account belongs to exactly one CIF. The database does not enforce this yet.
- **Generic customer table:** `core.customer` holds only information common to all customers. Details specific to a customer type go in other tables, to be developed later.
- **Format rules in one place:** all regex and format rules go into `core.regex_rule`, and their tags are explained in `core.regex_tag`.
- **Schema names are mandatory:** tables must be written as `core.customer`, not `customer`. `require_schema_name.sql` applies this by emptying the database's default schema search path.

## 4. Tables

The five required columns are in every table and are not repeated below.

### Main tables

**`core.customer`**

| Group | Columns |
|---|---|
| Bank | `cif_no` varchar(20), `branch_code` char(3), `customer_type` char(3) |
| Personal | `salutation` char(3), `first_name`, `middle_name`, `last_name` varchar(100), `short_name` varchar(50), `dob` date, `gender` char(1) |
| Identity | `identity_type` varchar(10), `identity_value` varchar(50) |
| Contact | `mobile_code` varchar(5), `mobile_num`, `telephone_num` varchar(20) |
| Address | Address columns, listed below |

**`core.branch`**

| Group | Columns |
|---|---|
| Branch | `branch_code` char(3), `branch_name` varchar(100) |
| Address | Address columns, listed below |

**`core.account`:** `account_no`, `cif_no` varchar(20), `branch_code`, `account_category_code`, `currency_code` char(3), `open_date` date

**Address columns, the same in `customer` and `branch`:** `house_num` varchar(50), `street`, `block`, `town` varchar(100), `city_code`, `region_code` varchar(3), `country_code` char(2)

### Lookup tables

| Table | Columns |
|---|---|
| `core.country` | `country_code` char(2), `country_name` varchar(100), `phone_code` varchar(5) |
| `core.region` | `country_code` char(2), `region_code` varchar(3), `region_name` varchar(100) |
| `core.city` | `country_code` char(2), `region_code` varchar(3), `city_code` varchar(3), `city_name` varchar(100) |
| `core.currency` | `currency_code` char(3), `currency_name` varchar(100), `minor_unit` smallint |
| `core.customer_type` | `customer_type_code` char(3), `customer_type_desc` varchar(100) |
| `core.customer_sub_type` | `customer_type_code` char(3), `sub_type_code` varchar(7), `sub_type_desc` varchar(100) |
| `core.account_category` | `account_category_code` char(3), `account_category_desc` varchar(100) |
| `core.identity_type` | `country_code` char(2), `identity_code` varchar(10), `identity_desc` varchar(100), `identity_char_limit` integer, `identity_rule` varchar(100) |
| `core.gender` | `gender_code` char(1), `gender_desc` varchar(50) |
| `core.salutation` | `salutation_code` char(3), `salutation_desc` varchar(50) |

### Map table

| Table | Columns |
|---|---|
| `core.customer_type_map` | `cif_no` varchar(20), `customer_type_code` char(3), `sub_type_code` varchar(7) |

It links each customer to their customer type and sub types, with one row per sub type.

### Rules tables

| Table | Columns |
|---|---|
| `core.regex_rule` | `rule_group` varchar(20), `rule_tag` varchar(20), `rule_regex` varchar(200) |
| `core.regex_tag` | `tag_code` varchar(20), `tag_desc` varchar(100) |

`regex_rule` maps each tag to its regex, and `rule_group` says where the rule is used, such as `IDENTITY`. `regex_tag` explains each tag for people. The identity tags are `d` (digit), `a` (capital letter), `x` (either), `[ ]` (optional) and `|` (or).

## 5. How the tables relate

These links work by matching codes. The database does not enforce them.

| Column | Matches |
|---|---|
| `customer.branch_code` | `branch.branch_code` |
| `customer.salutation` | `salutation.salutation_code` |
| `customer.gender` | `gender.gender_code` |
| `customer.customer_type` | `customer_type.customer_type_code` |
| `customer_type_map.cif_no` | `customer.cif_no` |
| `customer_type_map.customer_type_code` + `sub_type_code` | The same two columns in `customer_sub_type` |
| `customer_sub_type.customer_type_code` | `customer_type.customer_type_code` |
| `account.cif_no` | `customer.cif_no` |
| `account.branch_code` | `branch.branch_code` |
| `account.currency_code` | `currency.currency_code` |
| `account.account_category_code` | `account_category.account_category_code` |
| `customer.identity_type` | `identity_type.identity_code` |
| `customer.mobile_code` | `country.phone_code` |
| `regex_rule.rule_tag` | `regex_tag.tag_code` |
| Tags inside `identity_type.identity_rule` | `regex_rule.rule_tag`, group `IDENTITY` |
| `country_code` in `customer`, `branch`, `region`, `city` and `identity_type` | `country.country_code` |
| `country_code` + `region_code` in `customer`, `branch` and `city` | The same two columns in `region` |
| `country_code` + `region_code` + `city_code` in `customer` and `branch` | The same three columns in `city` |

Region codes repeat between countries, so a region is always identified together with its country. Phone codes also repeat: the United States and Canada both use `+1`.

## 6. Data

| Table | Rows | Coverage |
|---|---|---|
| `country` | 249 | All ISO 3166-1 countries and territories |
| `region` | 3,590 | Top-level ISO 3166-2 regions of 200 countries |
| `city` | 3,094 | 406 in Pakistan, 2,688 elsewhere |
| `currency` | 155 | Active ISO 4217 currencies, without fund units, metals and special codes |
| `salutation` | 7 | General salutations only |
| `gender` | 7 | Male, female and five further options |
| `customer_type` | 40 | Individuals, businesses, institutions and other organizations |
| `account_category` | 15 | Deposit, lending, investment and special purpose accounts |
| `identity_type` | 461 | 16 for Pakistan, 436 for 198 other countries, 9 used worldwide |
| `regex_rule` | 6 | The regex for each identity tag |
| `regex_tag` | 6 | The meaning of each identity tag |
| `customer_sub_type` | 1,600 | 40 for each customer type, taken from `customer_sub_type.md` and the two files it links to |
| `branch` | 1,000 | 400 in Pakistan, 599 in 122 other countries, 1 online |
| `customer_type_map` | 1,680 | One to three sub types for each of the 1,000 customers |
| `customer` | 1,000 | 800 individuals and 200 sole proprietors, 500 of them linked to Pakistan |

All rows use `SYSTEM` as maker and checker. Each data script must be run only once, because nothing yet prevents duplicate rows.

**Points to know about the data**

- **Branches:** codes `000` to `998` are physical branches in random cities. Their names and street addresses are made-up test data. Code `999` is Online Digital Banking and has no address or country.
- **Customers:** all people, addresses, phones and identity numbers are made up. Phone numbers start with `000` and Pakistani identity numbers start with `0`, so they are visibly fake. Every `IND` and `SOL` sub type is used, through `customer_type_map`. CIF numbers are a simple 10-digit sequence, because no CIF format has been decided.
- **Identity types:** each code starts with its country, such as `PK_CNIC`, so the code alone identifies the issuing country. Worldwide documents have no country.
- **Identity formats:** `identity_rule` is a pattern that can be compared with the ID number. A CNIC is `ddddddddddddd`, meaning 13 digits. The tags are explained in `core.regex_tag`. `identity_char_limit` is the maximum length. Both assume capital letters and no dashes or spaces. 100 types have no confirmed format. Many of the others are from general knowledge and need checking before they are enforced.
- **Cities:** Pakistan covers cities and towns of about 15,000+ people, plus district headquarters. Other countries cover capitals, cities of 300,000+, regional capitals of 100,000+ and each country's largest city.
- **City codes:** about 2,000 are UN/LOCODE codes. The rest, including all of Pakistan's, are project codes and not an official standard.
- **No regions:** 49 countries and territories have no regions in the ISO list, so `region_code` is empty for their 66 cities and for the 7 branches located there.
- **Listed twice:** some territories, such as Hong Kong, are both a country and a region of another country.
- **Spelling:** names use plain English letters without accents.
- **Not independently checked:** country names, phone codes and the first 197 Pakistani cities were written from general knowledge.
- **Source credit:** most city data comes from GeoNames (CC BY 4.0), which requires credit. The credit is in the script header.

## 7. Database status

Confirmed on 26 December 2026 by row counts run in the `bank` database.

| Table | Rows loaded | Matches script |
|---|---|---|
| `country` | 249 | Yes |
| `region` | 3,590 | Yes |
| `city` | 3,094 | Yes |
| `branch` | 1,000 | Yes |
| `identity_type` | 461 | Yes |
| `gender` | 7 | Yes |
| `salutation` | 7 | Yes |
| `regex_rule` | 6 | Yes |
| `regex_tag` | 6 | Yes |
| `customer_type` | 40 | Yes |
| `customer_sub_type` | 1,600 | Yes |
| `customer` | 1,000 | Yes |
| `customer_type_map` | 1,680 | Yes |

- The database was 8,846 kB before the customer tables were loaded, including PostgreSQL's own system data.
- **Not confirmed:** whether the schema name rule is active, and whether the `account`, `account_category` and `currency` scripts have been run.
- The row counts confirm that the data is loaded. They do not check that each value is correct.

## 8. Known limits of the current design

- Some customer types overlap, such as Financial Institution and Insurance Entity, and there is no rule yet for which one to choose. There is no separate type for minors.
- Duplicate rows, empty values and codes that do not exist are all accepted.
- All 1,000 three-digit branch codes are in use, so no numeric code is left for a new branch.
- The customer type is stored in both `customer` and `customer_type_map`, and nothing yet keeps the two the same.
- `sr_no` is not generated automatically and must be supplied for every row.
- `identity_char_limit` and `identity_rule` are stored but not checked against `identity_value`. Nothing yet uses `core.regex_rule` to compare them.
- `core.customer` is designed for people. It has no columns for a company name or registration number, so the test customers are only `IND` and `SOL`.
- `core.account` has no balance, status or closing date.
- `core.customer` has no columns for nationality or tax residence.

## 9. Undecided

- Whether sole proprietorship sub types keep the prefix `SP`, as scripted now, or use the type code `SOL`.
- Whether each customer type is marked in the table as a person or an organization.
- Whether a CIF number is unique across the whole bank or only within one country.
- Whether `sr_no` should be generated automatically.
- The account number format.
- How account balances and account status are stored.
- How joint customers are handled, because each account belongs to one CIF.
- Which customer types may hold each account category.
