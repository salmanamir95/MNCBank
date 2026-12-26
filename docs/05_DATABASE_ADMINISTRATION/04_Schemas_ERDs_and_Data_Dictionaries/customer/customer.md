# Customer

A customer is a person or organization that banks with Simple Bank. `core.customer` holds only the general information common to all customers. Details specific to one customer type will go in other tables later.

| Table | Rows | Purpose |
|---|---|---|
| `core.customer` | 1,000 (test data) | Who the customer is |
| `core.customer_type` | 40 | The list of customer types |
| `core.customer_sub_type` | 1,600 | The list of sub types in each type |
| `core.customer_type_map` | 1,680 (test data) | Which type and sub types each customer has |

Salutation, gender and identity type are covered in [customer_lookup.md](customer_lookup.md).

## The customer table

| Column | Type | Meaning |
|---|---|---|
| `cif_no` | varchar(20) | Customer number. A 10-digit sequence for now, because no format is decided |
| `branch_code` | char(3) | Branch the customer belongs to, from `core.branch` |
| `salutation` | char(3) | Title, from `core.salutation` |
| `first_name` | varchar(100) | First name |
| `middle_name` | varchar(100) | Middle name, if any |
| `last_name` | varchar(100) | Last name |
| `short_name` | varchar(50) | Short form of the name. Test data uses first and last name |
| `dob` | date | Date of birth |
| `gender` | char(1) | Gender, from `core.gender` |
| `customer_type` | char(3) | Customer type, from `core.customer_type` |
| `identity_type` | varchar(10) | Kind of identity document, from `core.identity_type` |
| `identity_value` | varchar(50) | Number on that document, without dashes or spaces |
| `mobile_code` | varchar(5) | Dialling code of the mobile number, such as `+92` |
| `mobile_num` | varchar(20) | Mobile number without the dialling code |
| `telephone_num` | varchar(20) | Landline number, if any |
| `house_num` | varchar(50) | House or building number, such as `193-A` |
| `street` | varchar(100) | Street name or number |
| `block` | varchar(100) | Block or sector |
| `town` | varchar(100) | Town or neighbourhood |
| `city_code` | varchar(3) | City, from `core.city` |
| `region_code` | varchar(3) | Region, from `core.region`. Empty where the country has no regions |
| `country_code` | char(2) | Country, from `core.country` |

## Types and sub types

**The rules**

1. A customer has exactly **one** customer type.
2. A customer can have **several** sub types.
3. Every sub type must belong to the customer's type. An `IND` customer cannot have a `PAR` sub type.
4. Every type code and sub type code is unique across both lists.

The database does not enforce these rules yet.

**Customer type** is the broad kind of customer. All 40 are defined in [customer_category.md](customer_category.md).

| Column | Type | Meaning |
|---|---|---|
| `customer_type_code` | char(3) | Three-letter code, such as `IND` |
| `customer_type_desc` | varchar(100) | Name of the type, such as Individual |

**Customer sub type** is a narrower group inside one type. All 1,600 are defined in [customer_sub_type.md](customer_sub_type.md).

| Column | Type | Meaning |
|---|---|---|
| `customer_type_code` | char(3) | The type this sub type belongs to |
| `sub_type_code` | varchar(7) | Type code and a number, such as `IND-005`. `SOL` sub types start with `SP` |
| `sub_type_desc` | varchar(100) | Name of the sub type |

The table stores only the sub type's name. Its longer description is in the documents.

**Customer type map** connects customers to the two lists, with one row for each sub type a customer has.

| Column | Type | Meaning |
|---|---|---|
| `cif_no` | varchar(20) | The customer, from `core.customer` |
| `customer_type_code` | char(3) | The customer's type. The same in every row of one customer |
| `sub_type_code` | varchar(7) | One of the customer's sub types |

**Example:** customer `0000000001` is an individual with three sub types.

| `cif_no` | `customer_type_code` | `sub_type_code` | Meaning |
|---|---|---|---|
| `0000000001` | `IND` | `IND-011` | Affluent Individual |
| `0000000001` | `IND` | `IND-033` | Joint Personal Banking Customer |
| `0000000001` | `IND` | `IND-008` | Individual Business Owner |

The customer type is stored in both `customer` and `customer_type_map`. Any change must be made in both.

## The test customers

| Fact | Value |
|---|---|
| Types used | 800 `IND`, 200 `SOL` |
| Live in Pakistan | 471 |
| Countries of residence | 115 |
| Use the online branch | 41 |
| One, two or three sub types | 494, 332 and 174 customers |

- Every person, address, phone and identity number is made up. Phone numbers start with `000` and Pakistani identity numbers start with `0`, so they are visibly fake.
- 40 customers have no salutation, because their gender is neither male nor female.

## Known limits

- The table is designed for people. It has no company name or registration number, so 38 of the 40 types have no customers.
- It holds one identity document, one mobile number and one address per customer.
- It has no nationality or tax residence.
- Nothing stops two customers from having the same CIF number.
