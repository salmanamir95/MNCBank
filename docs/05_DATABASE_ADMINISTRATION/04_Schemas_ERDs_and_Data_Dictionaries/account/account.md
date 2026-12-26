# Account

An account is an arrangement a customer holds with the bank, such as a savings account or a loan.

| Table | Rows | Create script | Data script |
|---|---|---|---|
| `core.account` | None yet | `create_account.sql` | None yet |
| `core.account_category` | 15 | `create_account_category.sql` | `populate_account_category.sql` |

The categories are defined in [account_category.md](account_category.md).

## The account table

| Column | Type | Meaning |
|---|---|---|
| `account_no` | varchar(20) | Account number. No format is decided |
| `cif_no` | varchar(20) | The customer who holds the account, from `core.customer` |
| `branch_code` | char(3) | Branch the account belongs to, from `core.branch`. It can differ from the customer's own branch |
| `account_category_code` | char(3) | Kind of account, from `core.account_category` |
| `currency_code` | char(3) | Currency of the account, from `core.currency`. See [currency.md](../location/currency.md) |
| `open_date` | date | Date the account was opened |

## The rules

1. A customer can have **many** accounts.
2. Each account belongs to exactly **one** customer.
3. Each account has exactly **one** category.

The database does not enforce these rules yet.

## Known limits

- It has no balance, status or closing date. These are not decided yet.
- Nothing stops two accounts from having the same number, or an account from using a customer that does not exist.
- A second holder of a joint account cannot be recorded.
