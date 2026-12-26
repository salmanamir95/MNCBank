# Currency

A currency is the money an account is held in, such as Pakistan Rupee.

| Table | Rows | Create script | Data script |
|---|---|---|---|
| `core.currency` | 155 | `create_currency.sql` | `populate_currency.sql` |

**Status:** scripted on 26 December 2026. Not confirmed as loaded into the database.

## Columns

| Column | Type | Meaning |
|---|---|---|
| `currency_code` | char(3) | Three-letter ISO 4217 code, such as `PKR` |
| `currency_name` | varchar(100) | Name in plain English letters |
| `minor_unit` | smallint | Number of decimal places the currency uses |

`core.account` uses `currency_code`. The database does not enforce the link yet.

## Decimal places

| `minor_unit` | Currencies | Example |
|---|---|---|
| 0 | 16: `BIF`, `CLP`, `DJF`, `GNF`, `ISK`, `JPY`, `KMF`, `KRW`, `PYG`, `RWF`, `UGX`, `VND`, `VUV`, `XAF`, `XOF`, `XPF` | 500 yen |
| 2 | The other 132 | 500.25 rupees |
| 3 | 7: `BHD`, `IQD`, `JOD`, `KWD`, `LYD`, `OMR`, `TND` | 500.255 Kuwaiti dinars |

## Points to know

- **Source:** ISO 4217 List One, published by SIX Group on 17 September 2026. ISO changes the list from time to time, so check it for updates.
- **Left out:** 23 of the 178 ISO codes, because they are not everyday money. They are fund units such as `CLF`, precious metals such as `XAU`, and special codes such as `XTS` for testing.
- **Venezuela has two codes**, `VES` and `VED`. ISO gives both the same name.
- **Not linked to countries:** the table does not say which country uses which currency.
- **No exchange rates** are stored.

## All currencies

| Code | Currency | Decimal places |
|---|---|---|
| `AED` | UAE Dirham | 2 |
| `AFN` | Afghani | 2 |
| `ALL` | Lek | 2 |
| `AMD` | Armenian Dram | 2 |
| `AOA` | Kwanza | 2 |
| `ARS` | Argentine Peso | 2 |
| `AUD` | Australian Dollar | 2 |
| `AWG` | Aruban Florin | 2 |
| `AZN` | Azerbaijan Manat | 2 |
| `BAM` | Convertible Mark | 2 |
| `BBD` | Barbados Dollar | 2 |
| `BDT` | Taka | 2 |
| `BHD` | Bahraini Dinar | 3 |
| `BIF` | Burundi Franc | 0 |
| `BMD` | Bermudian Dollar | 2 |
| `BND` | Brunei Dollar | 2 |
| `BOB` | Boliviano | 2 |
| `BRL` | Brazilian Real | 2 |
| `BSD` | Bahamian Dollar | 2 |
| `BTN` | Ngultrum | 2 |
| `BWP` | Pula | 2 |
| `BYN` | Belarusian Ruble | 2 |
| `BZD` | Belize Dollar | 2 |
| `CAD` | Canadian Dollar | 2 |
| `CDF` | Congolese Franc | 2 |
| `CHF` | Swiss Franc | 2 |
| `CLP` | Chilean Peso | 0 |
| `CNY` | Yuan Renminbi | 2 |
| `COP` | Colombian Peso | 2 |
| `CRC` | Costa Rican Colon | 2 |
| `CUP` | Cuban Peso | 2 |
| `CVE` | Cabo Verde Escudo | 2 |
| `CZK` | Czech Koruna | 2 |
| `DJF` | Djibouti Franc | 0 |
| `DKK` | Danish Krone | 2 |
| `DOP` | Dominican Peso | 2 |
| `DZD` | Algerian Dinar | 2 |
| `EGP` | Egyptian Pound | 2 |
| `ERN` | Nakfa | 2 |
| `ETB` | Ethiopian Birr | 2 |
| `EUR` | Euro | 2 |
| `FJD` | Fiji Dollar | 2 |
| `FKP` | Falkland Islands Pound | 2 |
| `GBP` | Pound Sterling | 2 |
| `GEL` | Lari | 2 |
| `GHS` | Ghana Cedi | 2 |
| `GIP` | Gibraltar Pound | 2 |
| `GMD` | Dalasi | 2 |
| `GNF` | Guinean Franc | 0 |
| `GTQ` | Quetzal | 2 |
| `GYD` | Guyana Dollar | 2 |
| `HKD` | Hong Kong Dollar | 2 |
| `HNL` | Lempira | 2 |
| `HTG` | Gourde | 2 |
| `HUF` | Forint | 2 |
| `IDR` | Rupiah | 2 |
| `ILS` | New Israeli Sheqel | 2 |
| `INR` | Indian Rupee | 2 |
| `IQD` | Iraqi Dinar | 3 |
| `IRR` | Iranian Rial | 2 |
| `ISK` | Iceland Krona | 0 |
| `JMD` | Jamaican Dollar | 2 |
| `JOD` | Jordanian Dinar | 3 |
| `JPY` | Yen | 0 |
| `KES` | Kenyan Shilling | 2 |
| `KGS` | Som | 2 |
| `KHR` | Riel | 2 |
| `KMF` | Comorian Franc | 0 |
| `KPW` | North Korean Won | 2 |
| `KRW` | Won | 0 |
| `KWD` | Kuwaiti Dinar | 3 |
| `KYD` | Cayman Islands Dollar | 2 |
| `KZT` | Tenge | 2 |
| `LAK` | Lao Kip | 2 |
| `LBP` | Lebanese Pound | 2 |
| `LKR` | Sri Lanka Rupee | 2 |
| `LRD` | Liberian Dollar | 2 |
| `LSL` | Loti | 2 |
| `LYD` | Libyan Dinar | 3 |
| `MAD` | Moroccan Dirham | 2 |
| `MDL` | Moldovan Leu | 2 |
| `MGA` | Malagasy Ariary | 2 |
| `MKD` | Denar | 2 |
| `MMK` | Kyat | 2 |
| `MNT` | Tugrik | 2 |
| `MOP` | Pataca | 2 |
| `MRU` | Ouguiya | 2 |
| `MUR` | Mauritius Rupee | 2 |
| `MVR` | Rufiyaa | 2 |
| `MWK` | Malawi Kwacha | 2 |
| `MXN` | Mexican Peso | 2 |
| `MYR` | Malaysian Ringgit | 2 |
| `MZN` | Mozambique Metical | 2 |
| `NAD` | Namibia Dollar | 2 |
| `NGN` | Naira | 2 |
| `NIO` | Cordoba Oro | 2 |
| `NOK` | Norwegian Krone | 2 |
| `NPR` | Nepalese Rupee | 2 |
| `NZD` | New Zealand Dollar | 2 |
| `OMR` | Rial Omani | 3 |
| `PAB` | Balboa | 2 |
| `PEN` | Sol | 2 |
| `PGK` | Kina | 2 |
| `PHP` | Philippine Peso | 2 |
| `PKR` | Pakistan Rupee | 2 |
| `PLN` | Zloty | 2 |
| `PYG` | Guarani | 0 |
| `QAR` | Qatari Rial | 2 |
| `RON` | Romanian Leu | 2 |
| `RSD` | Serbian Dinar | 2 |
| `RUB` | Russian Ruble | 2 |
| `RWF` | Rwanda Franc | 0 |
| `SAR` | Saudi Riyal | 2 |
| `SBD` | Solomon Islands Dollar | 2 |
| `SCR` | Seychelles Rupee | 2 |
| `SDG` | Sudanese Pound | 2 |
| `SEK` | Swedish Krona | 2 |
| `SGD` | Singapore Dollar | 2 |
| `SHP` | Saint Helena Pound | 2 |
| `SLE` | Leone | 2 |
| `SOS` | Somali Shilling | 2 |
| `SRD` | Surinam Dollar | 2 |
| `SSP` | South Sudanese Pound | 2 |
| `STN` | Dobra | 2 |
| `SVC` | El Salvador Colon | 2 |
| `SYP` | Syrian Pound | 2 |
| `SZL` | Lilangeni | 2 |
| `THB` | Baht | 2 |
| `TJS` | Somoni | 2 |
| `TMT` | Turkmenistan New Manat | 2 |
| `TND` | Tunisian Dinar | 3 |
| `TOP` | Pa'anga | 2 |
| `TRY` | Turkish Lira | 2 |
| `TTD` | Trinidad and Tobago Dollar | 2 |
| `TWD` | New Taiwan Dollar | 2 |
| `TZS` | Tanzanian Shilling | 2 |
| `UAH` | Hryvnia | 2 |
| `UGX` | Uganda Shilling | 0 |
| `USD` | US Dollar | 2 |
| `UYU` | Peso Uruguayo | 2 |
| `UZS` | Uzbekistan Sum | 2 |
| `VED` | Bolivar Soberano | 2 |
| `VES` | Bolivar Soberano | 2 |
| `VND` | Dong | 0 |
| `VUV` | Vatu | 0 |
| `WST` | Tala | 2 |
| `XAF` | CFA Franc BEAC | 0 |
| `XCD` | East Caribbean Dollar | 2 |
| `XCG` | Caribbean Guilder | 2 |
| `XOF` | CFA Franc BCEAO | 0 |
| `XPF` | CFP Franc | 0 |
| `YER` | Yemeni Rial | 2 |
| `ZAR` | Rand | 2 |
| `ZMW` | Zambian Kwacha | 2 |
| `ZWG` | Zimbabwe Gold | 2 |
