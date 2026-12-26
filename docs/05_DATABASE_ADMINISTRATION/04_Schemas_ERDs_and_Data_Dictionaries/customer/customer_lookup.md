# Customer Lookup Lists

Three lists support the customer table: salutation, gender and identity type.

## Salutation

The title used before a customer's name.

| Column | Type | Meaning |
|---|---|---|
| `salutation_code` | char(3) | Code of up to three letters |
| `salutation_desc` | varchar(50) | Title in full |

| Code | Title |
|---|---|
| `MR` | Mr |
| `MRS` | Mrs |
| `MS` | Ms |
| `MIS` | Miss |
| `MST` | Master |
| `SIR` | Sir |
| `MDM` | Madam |

Professional titles, such as Doctor, are left out on purpose. The column is `char(3)`, so PostgreSQL pads the two-letter codes `MR` and `MS` with a space. Normal comparisons ignore it.

## Gender

| Column | Type | Meaning |
|---|---|---|
| `gender_code` | char(1) | One-letter code |
| `gender_desc` | varchar(50) | Meaning of the code |

| Code | Gender |
|---|---|
| `M` | Male |
| `F` | Female |
| `T` | Transgender |
| `I` | Intersex |
| `N` | Non-binary |
| `O` | Other |
| `U` | Undisclosed |

`U` means the customer chose not to say. `O` means a gender not in the list.

## Identity type

A document that proves who a customer is, such as a national identity card or passport.

| Column | Type | Meaning |
|---|---|---|
| `country_code` | char(2) | Issuing country. Empty for documents used worldwide |
| `identity_code` | varchar(10) | Country code and document, such as `PK_CNIC` |
| `identity_desc` | varchar(100) | Name of the document |
| `identity_char_limit` | integer | Maximum length of the number, without dashes or spaces |
| `identity_rule` | varchar(100) | Pattern of the number. See [regex.md](../rules/regex.md) |

| Coverage | Documents |
|---|---|
| Pakistan | 16 |
| 198 other countries | 436 |
| Used worldwide | 9 |
| **Total** | **461** |

**Pakistan**

| Code | Document | Maximum length | Pattern |
|---|---|---|---|
| `PK_CNIC` | Computerized National Identity Card | 13 | `ddddddddddddd` |
| `PK_SNIC` | Smart National Identity Card | 13 | `ddddddddddddd` |
| `PK_NICOP` | National Identity Card for Overseas Pakistanis | 13 | `ddddddddddddd` |
| `PK_SNICOP` | Smart National Identity Card for Overseas Pakistanis | 13 | `ddddddddddddd` |
| `PK_POC` | Pakistan Origin Card | 13 | `ddddddddddddd` |
| `PK_SPOC` | Smart Pakistan Origin Card | 13 | `ddddddddddddd` |
| `PK_CRC` | Child Registration Certificate (Form-B) | 13 | `ddddddddddddd` |
| `PK_JUV` | Juvenile Card | 13 | `ddddddddddddd` |
| `PK_PP` | Passport | 9 | `aaddddddd` |
| `PK_ARC` | Alien Registration Card | Not confirmed | Not confirmed |
| `PK_POR` | Proof of Registration Card (Afghan refugees) | Not confirmed | Not confirmed |
| `PK_ACC` | Afghan Citizen Card | Not confirmed | Not confirmed |
| `PK_DL` | Driving Licence | Not confirmed | Not confirmed |
| `PK_FRC` | Family Registration Certificate | Not confirmed | Not confirmed |
| `PK_BC` | Birth Certificate | Not confirmed | Not confirmed |
| `PK_NTN` | National Tax Number | 8 | `dddddddd` |

**Used worldwide**

| Code | Document | Maximum length | Pattern |
|---|---|---|---|
| `DL` | Driving Licence (other countries) | Not confirmed | Not confirmed |
| `RP` | Residence Permit (other countries) | Not confirmed | Not confirmed |
| `BC` | Birth Certificate | Not confirmed | Not confirmed |
| `RTD` | Refugee Travel Document | 9 | `xxxxxx[x][x][x]` |
| `STD` | Stateless Person Travel Document | 9 | `xxxxxx[x][x][x]` |
| `ETD` | Emergency Travel Document | 9 | `xxxxxx[x][x][x]` |
| `UNLP` | United Nations Laissez-Passer | 9 | `xxxxxx[x][x][x]` |
| `SID` | Seafarer's Identity Document | 9 | `xxxxxx[x][x][x]` |
| `OTH` | Other Identity Document | Not confirmed | Not confirmed |

**Points to know**

- 100 of the 461 documents have no confirmed format, so their length and pattern are empty.
- Many of the other formats come from general knowledge. Check them before enforcing them.
- Nothing yet compares a customer's `identity_value` with the pattern.

**Sources:** State Bank of Pakistan AML regulations and NADRA for Pakistan, and Wikipedia's identity card lists for other countries.
