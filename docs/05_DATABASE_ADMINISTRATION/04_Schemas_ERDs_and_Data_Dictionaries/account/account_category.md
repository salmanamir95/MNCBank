# Account Categories (Level 1)

An account category is the broad kind of account a customer holds, also called Level 1 or L1.

**Status:** scripted on 26 December 2026 in `populate_account_category.sql`. Not confirmed as loaded into the database. The categories come from general banking knowledge and were not checked against any country's regulations.

Each account has exactly one category. The account table and its rules are in [account.md](account.md).

## The table

`core.account_category` has 15 rows.

| Column | Type | Meaning |
|---|---|---|
| `account_category_code` | char(3) | Three-letter code, such as `SAV` |
| `account_category_desc` | varchar(100) | Name of the category, such as Savings Account |

The table stores only the code and name. The group and coverage below are in this document only.

## The categories

| # | Code | Category | Group | Coverage |
|---|---|---|---|---|
| 1 | `CUR` | Current Account | Deposit | Everyday payments, with money available at any time |
| 2 | `SAV` | Savings Account | Deposit | Money set aside, usually earning a return, and available when needed |
| 3 | `CAL` | Call / Notice Deposit | Deposit | Deposits with no fixed end date, withdrawn on demand or after agreed notice |
| 4 | `TRM` | Term Deposit | Deposit | A fixed amount placed until an agreed date |
| 5 | `RET` | Retirement Account | Deposit | Long-term retirement savings with restricted withdrawal |
| 6 | `WAL` | Wallet / Prepaid Account | Deposit | Stored value for digital wallets and prepaid cards |
| 7 | `LON` | Loan / Financing Account | Lending | An amount financed and repaid over time, such as a personal, home or vehicle loan |
| 8 | `REV` | Revolving Credit Account | Lending | A credit limit that can be used, repaid and used again |
| 9 | `CRD` | Credit Card Account | Lending | Balances owed on a credit card |
| 10 | `TRF` | Trade Finance Account | Lending | Letters of credit, guarantees and import or export financing |
| 11 | `INV` | Investment Account | Investment | Money the bank invests for the customer, such as in funds or managed portfolios |
| 12 | `SEC` | Securities / Custody Account | Investment | Shares, bonds and other securities held in safekeeping |
| 13 | `ESC` | Escrow Account | Special purpose | Money held until agreed conditions are met |
| 14 | `MRG` | Margin / Collateral Account | Special purpose | Cash held as security for another obligation |
| 15 | `VOS` | Vostro / Correspondent Account | Special purpose | An account another bank holds with this bank |

## Groups

| Group | Meaning |
|---|---|
| Deposit | The bank holds the customer's money and owes it back |
| Lending | The customer owes the bank, or the bank has committed to pay for them |
| Investment | The customer owns investments that the bank manages or keeps safe |
| Special purpose | The money is held for a specific arrangement |

## Choosing between similar categories

| If unsure between | Use this test |
|---|---|
| `SAV` and `CAL` | `CAL` is a deposit placed on call or notice terms. Ordinary savings are `SAV` |
| `CAL` and `TRM` | `TRM` has an agreed end date. `CAL` does not |
| `CUR` and `REV` | An overdraft limit on a current account stays `CUR`. A separate credit line is `REV` |
| `LON` and `REV` | A repaid `LON` amount cannot be drawn again. A repaid `REV` amount can |
| `INV` and `SEC` | The bank invests or manages the money in `INV`. It only keeps the securities safe in `SEC` |

## What is not a category

L1 is generic, so it does not repeat facts that belong elsewhere:

| Fact | Why it is not a category |
|---|---|
| Customer type, such as individual or corporate | Already known from the CIF |
| Currency | A savings account is `SAV` in any currency |
| Islamic or conventional | Describes how the account works, and can apply to most categories |
| Status, such as active, dormant or closed | Changes during the life of an account |
| Named products, such as a student savings account | Narrower than L1 |

The bank's own accounts are also left out, because they do not belong to a customer. Examples are internal ledger accounts and nostro accounts, which this bank holds with other banks.

## Open points

- **Joint accounts:** with one CIF per account, a second holder cannot be recorded on the account. The sub type `IND-033` (Joint Personal Banking Customer) already exists, so how joint customers are handled is undecided.
- **Who can open what:** no rule yet says which customer types may hold each category.
