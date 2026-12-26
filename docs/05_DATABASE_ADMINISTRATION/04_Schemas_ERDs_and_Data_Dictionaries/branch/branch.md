# Branch

A branch is a place, or an online channel, where the bank serves customers. Every customer belongs to one branch.

| Table | Rows | Create script | Data script |
|---|---|---|---|
| `core.branch` | 1,000 | `create_branch.sql` | `populate_branch.sql` (test data) |

## Columns

| Column | Type | Meaning |
|---|---|---|
| `branch_code` | char(3) | Three-digit code, `000` to `999`. Leading zeros matter |
| `branch_name` | varchar(100) | Branch name |
| `house_num` | varchar(50) | House or building number, such as `193-A` |
| `street` | varchar(100) | Street name or number |
| `block` | varchar(100) | Block or sector |
| `town` | varchar(100) | Town or neighbourhood |
| `city_code` | varchar(3) | City, from `core.city` |
| `region_code` | varchar(3) | Region, from `core.region`. Empty where the country has no regions |
| `country_code` | char(2) | Country, from `core.country` |

## Kinds of branch

| Codes | Kind | Address |
|---|---|---|
| `000` to `998` | Physical branch | Has a full address |
| `999` | Online Digital Banking | None. All address columns are empty |

The kind is known only from the code. There is no column for it.

## Where the branches are

| Area | Branches |
|---|---|
| Pakistan | 400 |
| 122 other countries | 599 |
| Online | 1 |

**Within Pakistan:** Punjab 193, Sindh 91, Khyber Pakhtunkhwa 49, Balochistan 33, Islamabad 20, Azad Jammu and Kashmir 8, Gilgit-Baltistan 6.

## Points to know

- **This is test data.** Names and street addresses are made up. The cities are real.
- **All 1,000 codes are used.** A new branch needs either a free code or a longer or non-numeric code format.
- Seven branches have no region, because their countries have none.
