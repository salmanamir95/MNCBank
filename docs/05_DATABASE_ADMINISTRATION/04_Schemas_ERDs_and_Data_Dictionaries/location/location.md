# Location

Three lookup tables describe where a branch or customer is: country, region and city. Each level belongs to the one above it.

| Table | Rows | Create script | Data script |
|---|---|---|---|
| `core.country` | 249 | `create_country.sql` | `populate_country.sql` |
| `core.region` | 3,590 | `create_region.sql` | `populate_region.sql` |
| `core.city` | 3,094 | `create_city.sql` | `populate_city.sql` |

## Country

A country or territory in the ISO 3166-1 standard.

| Column | Type | Meaning |
|---|---|---|
| `country_code` | char(2) | Two-letter ISO code, such as `PK` |
| `country_name` | varchar(100) | Name in plain English letters |
| `phone_code` | varchar(5) | International dialling code with `+`, such as `+92` |

- Phone codes are not unique. The United States and Canada both use `+1`, so a phone code cannot identify a country.
- Three uninhabited territories have no phone code: Bouvet Island (`BV`), Heard Island and McDonald Islands (`HM`), and the United States Minor Outlying Islands (`UM`).

## Region

The first level below a country: a province, state, emirate or similar. The source is ISO 3166-2, top level only.

| Column | Type | Meaning |
|---|---|---|
| `country_code` | char(2) | Country the region belongs to |
| `region_code` | varchar(3) | ISO code without the country part, such as `PB` |
| `region_name` | varchar(100) | Name in plain English letters |

- **Region codes repeat between countries**, so always use the country and region codes together. `HK`, for example, is a region code in China, the Central African Republic and the Democratic Republic of the Congo.
- 200 countries have regions. The other 49 have none in the ISO list.

**Regions of Pakistan**

| Code | Region | Cities loaded |
|---|---|---|
| `BA` | Balochistan | 50 |
| `GB` | Gilgit-Baltistan | 12 |
| `IS` | Islamabad | 1 |
| `JK` | Azad Jammu and Kashmir | 16 |
| `KP` | Khyber Pakhtunkhwa | 56 |
| `PB` | Punjab | 188 |
| `SD` | Sindh | 83 |

## City

A city or town inside a region.

| Column | Type | Meaning |
|---|---|---|
| `country_code` | char(2) | Country the city is in |
| `region_code` | varchar(3) | Region the city is in. Empty for the 66 cities in countries without regions |
| `city_code` | varchar(3) | Three-character code, such as `LHE` |
| `city_name` | varchar(100) | Name in plain English letters |

- **City codes repeat between countries.** `BRS` is Bristol, Brussels and Barishal. A city code is unique only within its country.
- About 2,000 codes are UN/LOCODE codes. The rest, including all of Pakistan's, are project codes and not an official standard.

**Coverage**

| Area | Cities | What is included |
|---|---|---|
| Pakistan | 406 | Cities and towns of about 15,000+ people, plus district headquarters |
| Other countries | 2,688 | Capitals, cities of 300,000+, regional capitals of 100,000+, and each country's largest city |

Six countries or territories have no city.

## Territories listed twice

Some places, such as Hong Kong, appear both as a country and as a region of another country. This follows ISO and was kept on purpose. Hong Kong's cities are stored under the country `HK`.

## Sources

- **Regions:** ISO 3166-2, from the iso-codes package, version 4.20.1.
- **Cities:** mostly GeoNames (geonames.org), licensed CC BY 4.0, which requires credit. The first 197 Pakistani cities were written from general knowledge.
- **Country names and phone codes:** general knowledge, not independently checked.
