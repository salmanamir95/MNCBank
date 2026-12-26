# Customer Sub Types (Level 2)

This document lists the sub types for every customer type in [customer_category.md](customer_category.md).

- **Total:** 1,600 sub types, 40 for each of the 40 customer types.
- **Status:** draft for review, 26 December 2026. Scripted in `populate_customer_sub_type.sql`, loaded into the database.
- **Source:** the Individual and Sole Proprietorship lists were supplied by the project owner and stay in their own files. The other 38 lists were drafted from general banking knowledge. They were not checked against any country's regulations.

## How to read the codes

Each code is the customer type code followed by a number. For example, `PAR-001` is the first sub type of `PAR` (Partnership). The one exception is Sole Proprietorship, whose codes start with `SP` while its type code is `SOL`.

A customer has one customer type and can have several sub types, all from that type.

## Index

| # | Type | Category | Codes |
|---|---|---|---|
| 1 | `IND` | [Individual](sub_type_individual.md) | `IND-001` to `IND-040` |
| 2 | `SOL` | [Sole Proprietorship](sub_type_sole_proprietorship.md) | `SP-001` to `SP-040` |
| 3 | `PAR` | [Partnership](#par) | `PAR-001` to `PAR-040` |
| 4 | `SME` | [Micro, Small & Medium Enterprise (MSME)](#sme) | `SME-001` to `SME-040` |
| 5 | `COR` | [Corporate](#cor) | `COR-001` to `COR-040` |
| 6 | `MNC` | [Multinational Corporation (MNC)](#mnc) | `MNC-001` to `MNC-040` |
| 7 | `FIN` | [Financial Institution](#fin) | `FIN-001` to `FIN-040` |
| 8 | `NBF` | [Non-Bank Financial Institution (NBFI)](#nbf) | `NBF-001` to `NBF-040` |
| 9 | `INF` | [Investment Fund](#inf) | `INF-001` to `INF-040` |
| 10 | `IIN` | [Institutional Investor](#iin) | `IIN-001` to `IIN-040` |
| 11 | `GOV` | [Government / Public Sector](#gov) | `GOV-001` to `GOV-040` |
| 12 | `SOE` | [State-Owned Enterprise (SOE)](#soe) | `SOE-001` to `SOE-040` |
| 13 | `PIO` | [Public International Organization](#pio) | `PIO-001` to `PIO-040` |
| 14 | `NGO` | [Nonprofit / Non-Governmental Organization (NGO)](#ngo) | `NGO-001` to `NGO-040` |
| 15 | `TRS` | [Trust](#trs) | `TRS-001` to `TRS-040` |
| 16 | `FDN` | [Foundation](#fdn) | `FDN-001` to `FDN-040` |
| 17 | `COP` | [Cooperative / Mutual Organization](#cop) | `COP-001` to `COP-040` |
| 18 | `ASC` | [Association / Membership Organization](#asc) | `ASC-001` to `ASC-040` |
| 19 | `EDU` | [Educational Institution](#edu) | `EDU-001` to `EDU-040` |
| 20 | `HLT` | [Healthcare Institution](#hlt) | `HLT-001` to `HLT-040` |
| 21 | `REL` | [Religious Institution](#rel) | `REL-001` to `REL-040` |
| 22 | `REA` | [Real Estate / Property Entity](#rea) | `REA-001` to `REA-040` |
| 23 | `SPV` | [Special-Purpose Entity (SPE / SPV)](#spv) | `SPV-001` to `SPV-040` |
| 24 | `HLD` | [Holding Company](#hld) | `HLD-001` to `HLD-040` |
| 25 | `JVE` | [Partnership / Joint Venture Entity](#jve) | `JVE-001` to `JVE-040` |
| 26 | `PRO` | [Professional Practice / Firm](#pro) | `PRO-001` to `PRO-040` |
| 27 | `SWF` | [Sovereign Wealth Fund](#swf) | `SWF-001` to `SWF-040` |
| 28 | `PEN` | [Pension / Retirement Fund](#pen) | `PEN-001` to `PEN-040` |
| 29 | `INS` | [Insurance Entity](#ins) | `INS-001` to `INS-040` |
| 30 | `PAY` | [Payment / Electronic Money Institution](#pay) | `PAY-001` to `PAY-040` |
| 31 | `BRK` | [Broker / Dealer](#brk) | `BRK-001` to `BRK-040` |
| 32 | `CUS` | [Custodian / Securities Services Institution](#cus) | `CUS-001` to `CUS-040` |
| 33 | `UTL` | [Utility / Infrastructure Entity](#utl) | `UTL-001` to `UTL-040` |
| 34 | `DIP` | [Diplomatic Mission / Consular Entity](#dip) | `DIP-001` to `DIP-040` |
| 35 | `POL` | [Political Organization](#pol) | `POL-001` to `POL-040` |
| 36 | `CLB` | [Club / Society](#clb) | `CLB-001` to `CLB-040` |
| 37 | `AGR` | [Agricultural / Farming Entity](#agr) | `AGR-001` to `AGR-040` |
| 38 | `PBO` | [Public Benefit / Development Organization](#pbo) | `PBO-001` to `PBO-040` |
| 39 | `OTH` | [Other Legal Entity / Legal Arrangement](#oth) | `OTH-001` to `OTH-040` |
| 40 | `UNC` | [Unclassified / Pending Classification](#unc) | `UNC-001` to `UNC-040` |

<a id="par"></a>

## 3. Partnership (`PAR`)

General partnerships, limited partnerships and other partnership businesses.

| Code | Sub type | Description |
|---|---|---|
| `PAR-001` | General Partnership | All partners share management and liability |
| `PAR-002` | Limited Partnership (LP) | At least one general partner and one limited partner |
| `PAR-003` | Limited Liability Partnership (LLP) | Partners have limited personal liability |
| `PAR-004` | Limited Liability Limited Partnership (LLLP) | Limited partnership where general partners also have limited liability |
| `PAR-005` | Registered Partnership | Partnership registered with the relevant authority |
| `PAR-006` | Unregistered Partnership | Partnership operating under an agreement without registration |
| `PAR-007` | Partnership at Will | Partnership with no fixed end date |
| `PAR-008` | Fixed-Term Partnership | Partnership agreed for a set period |
| `PAR-009` | Family Partnership | Partners are members of one family |
| `PAR-010` | Spousal Partnership | Business owned by a married couple |
| `PAR-011` | Two-Partner Firm | Partnership with exactly two partners |
| `PAR-012` | Multi-Partner Firm | Partnership with several active partners |
| `PAR-013` | Partnership with Corporate Partner | At least one partner is a company |
| `PAR-014` | Partnership with Foreign Partner | At least one partner is a foreign national or entity |
| `PAR-015` | Partnership with Minor Beneficiary | A minor is admitted to the benefits where law permits |
| `PAR-016` | Partnership with Sleeping Partner | At least one partner invests but does not manage |
| `PAR-017` | Trading Partnership | Buying and selling goods |
| `PAR-018` | Retail Partnership | Shops and stores owned by partners |
| `PAR-019` | Wholesale and Distribution Partnership | Bulk supply and distribution |
| `PAR-020` | Import and Export Partnership | Cross-border trade in goods |
| `PAR-021` | Manufacturing Partnership | Production of goods |
| `PAR-022` | Construction Partnership | Building and contracting work |
| `PAR-023` | Property Development Partnership | Developing and selling property |
| `PAR-024` | Agricultural Partnership | Farming and livestock businesses |
| `PAR-025` | Transport and Logistics Partnership | Freight, delivery and passenger transport |
| `PAR-026` | Hospitality Partnership | Restaurants, hotels and catering |
| `PAR-027` | Technology Partnership | Software and technology businesses |
| `PAR-028` | Healthcare Partnership | Clinics and medical businesses owned by partners |
| `PAR-029` | Education Partnership | Schools and training centres owned by partners |
| `PAR-030` | Textile and Garment Partnership | Fabric, clothing and related production |
| `PAR-031` | Energy Partnership | Fuel, power and renewable energy businesses |
| `PAR-032` | Media and Creative Partnership | Production, design and advertising |
| `PAR-033` | Investment Partnership | Partners pool money to invest |
| `PAR-034` | Franchise Partnership | Partners operate a franchised brand |
| `PAR-035` | Foreign Partnership | Partnership formed under another country's law |
| `PAR-036` | Partnership in Formation | Partnership still completing its registration |
| `PAR-037` | Partnership under Reconstitution | Partners are joining, leaving or changing shares |
| `PAR-038` | Partnership under Dissolution | Partnership closing and settling its affairs |
| `PAR-039` | Other Partnership | Does not fit any sub type above |
| `PAR-040` | Unclassified Partnership | Temporary, until the correct sub type is confirmed |

<a id="sme"></a>

## 4. Micro, Small & Medium Enterprise (MSME) (`SME`)

Microbusinesses and small and medium-sized businesses.

| Code | Sub type | Description |
|---|---|---|
| `SME-001` | Micro Enterprise | Very small business under the local micro threshold |
| `SME-002` | Small Enterprise | Business within the local small-business threshold |
| `SME-003` | Medium Enterprise | Business within the local medium-business threshold |
| `SME-004` | Start-up Business | Newly formed business in its early years |
| `SME-005` | Growth-Stage Business | Business expanding quickly |
| `SME-006` | Established Small Business | Stable business with a trading history |
| `SME-007` | Home-Based Business | Business run from the owner's home |
| `SME-008` | Family-Owned SME | Owned and run by one family |
| `SME-009` | Women-Owned SME | Majority owned by women |
| `SME-010` | Youth-Owned SME | Majority owned by young entrepreneurs |
| `SME-011` | Minority or Disadvantaged-Owned SME | Owned by a group supported under local policy |
| `SME-012` | Rural Enterprise | Business based in a rural area |
| `SME-013` | Informal Micro Business | Small business not yet formally registered |
| `SME-014` | Newly Formalized Business | Business recently moved into formal registration |
| `SME-015` | Retail SME | Small and medium shops |
| `SME-016` | Wholesale SME | Bulk trading and distribution |
| `SME-017` | Import and Export SME | Smaller cross-border traders |
| `SME-018` | Manufacturing SME | Small and medium producers |
| `SME-019` | Cottage Industry | Small-scale production, often by hand |
| `SME-020` | Food and Beverage SME | Restaurants, bakeries and food producers |
| `SME-021` | Hospitality and Tourism SME | Small hotels, travel and leisure businesses |
| `SME-022` | Construction SME | Smaller contractors and builders |
| `SME-023` | Transport SME | Small fleet and delivery operators |
| `SME-024` | Agribusiness SME | Farm supply, processing and trading |
| `SME-025` | Technology SME | Software and technology firms |
| `SME-026` | E-commerce SME | Businesses that sell mainly online |
| `SME-027` | Healthcare SME | Small clinics, laboratories and pharmacies |
| `SME-028` | Education SME | Private schools, academies and training centres |
| `SME-029` | Professional Services SME | Consulting, design and advisory firms |
| `SME-030` | Creative and Media SME | Studios, agencies and production firms |
| `SME-031` | Textile and Garment SME | Clothing, fabric and tailoring businesses |
| `SME-032` | Automotive SME | Workshops, dealers and parts suppliers |
| `SME-033` | Energy and Environment SME | Solar, recycling and energy services |
| `SME-034` | Beauty and Wellness SME | Salons, gyms and wellness centres |
| `SME-035` | Franchise SME | Small operator of a franchised brand |
| `SME-036` | Supplier to Large Corporates | Business that depends on corporate buyers |
| `SME-037` | Government Contractor SME | Business that depends on public contracts |
| `SME-038` | Financially Distressed SME | Business under restructuring or repayment difficulty |
| `SME-039` | Other MSME | Does not fit any sub type above |
| `SME-040` | Unclassified MSME | Temporary, until the correct sub type is confirmed |

<a id="cor"></a>

## 5. Corporate (`COR`)

Established commercial companies and large domestic businesses.

| Code | Sub type | Description |
|---|---|---|
| `COR-001` | Private Limited Company | Company with privately held shares |
| `COR-002` | Public Unlisted Company | Public company not traded on an exchange |
| `COR-003` | Listed Company | Company traded on a stock exchange |
| `COR-004` | Single-Member Company | Company with one shareholder |
| `COR-005` | Company Limited by Guarantee | Members guarantee a fixed amount instead of holding shares |
| `COR-006` | Unlimited Company | Company whose members have unlimited liability |
| `COR-007` | Family-Owned Corporate | Large company controlled by one family |
| `COR-008` | Group Parent Company | Operating company that leads a corporate group |
| `COR-009` | Subsidiary Company | Company controlled by another company |
| `COR-010` | Associate or Affiliate Company | Company partly owned by a group |
| `COR-011` | Large Domestic Corporate | Major company operating in one country |
| `COR-012` | Mid-Market Corporate | Company between the SME and large-corporate segments |
| `COR-013` | Manufacturing Corporate | Industrial production |
| `COR-014` | Consumer Goods Corporate | Food, household and personal products |
| `COR-015` | Textile Corporate | Spinning, weaving and garment production |
| `COR-016` | Pharmaceutical Corporate | Drug and medical product makers |
| `COR-017` | Chemical and Fertilizer Corporate | Chemicals, plastics and fertilizers |
| `COR-018` | Cement and Building Materials Corporate | Cement, glass, tiles and similar materials |
| `COR-019` | Steel and Metals Corporate | Metal production and processing |
| `COR-020` | Automotive Corporate | Vehicle and parts makers |
| `COR-021` | Oil and Gas Corporate | Exploration, refining and fuel marketing |
| `COR-022` | Power Generation Corporate | Independent power producers |
| `COR-023` | Mining Corporate | Large-scale mineral extraction |
| `COR-024` | Construction and Engineering Corporate | Large contractors and engineering firms |
| `COR-025` | Telecommunications Corporate | Mobile, broadband and network operators |
| `COR-026` | Technology Corporate | Large software and hardware companies |
| `COR-027` | Retail Chain Corporate | Supermarkets and store chains |
| `COR-028` | Trading House | Large commodity and goods traders |
| `COR-029` | Transport and Logistics Corporate | Shipping, freight and logistics companies |
| `COR-030` | Airline and Aviation Corporate | Airlines and aviation services |
| `COR-031` | Hospitality Corporate | Hotel and restaurant groups |
| `COR-032` | Media and Entertainment Corporate | Broadcasters, publishers and studios |
| `COR-033` | Food Processing Corporate | Large-scale food and sugar production |
| `COR-034` | Packaging and Paper Corporate | Packaging, printing and paper makers |
| `COR-035` | Electronics and Appliances Corporate | Makers and assemblers of electronics |
| `COR-036` | Export-Oriented Corporate | Company earning mainly from exports |
| `COR-037` | Company in Formation | Company still completing incorporation |
| `COR-038` | Company under Restructuring or Liquidation | Company reorganizing or closing |
| `COR-039` | Other Corporate | Does not fit any sub type above |
| `COR-040` | Unclassified Corporate | Temporary, until the correct sub type is confirmed |

<a id="mnc"></a>

## 6. Multinational Corporation (MNC) (`MNC`)

Corporate groups operating across multiple countries.

| Code | Sub type | Description |
|---|---|---|
| `MNC-001` | Global Parent Company | Top company of an international group |
| `MNC-002` | Regional Headquarters | Manages group operations in a region |
| `MNC-003` | Country Subsidiary | Locally incorporated group company |
| `MNC-004` | Foreign Branch Office | Branch of a company based abroad |
| `MNC-005` | Representative or Liaison Office | Non-trading office of a foreign company |
| `MNC-006` | Group Treasury Centre | Manages group cash, funding and currency risk |
| `MNC-007` | Shared Service Centre | Provides finance, HR or IT to the group |
| `MNC-008` | Global Procurement Centre | Buys goods and services for the group |
| `MNC-009` | Regional Distribution Centre | Supplies group products across a region |
| `MNC-010` | Research and Development Centre | Group innovation and product development |
| `MNC-011` | Intellectual Property Company | Holds and licenses group brands and patents |
| `MNC-012` | Captive Finance Company | Finances the group's customers or dealers |
| `MNC-013` | International Joint Venture | Owned by partners from different countries |
| `MNC-014` | Listed Multinational | Group traded on one or more exchanges |
| `MNC-015` | Privately Held Multinational | International group without public shares |
| `MNC-016` | Family-Controlled Multinational | International group controlled by one family |
| `MNC-017` | State-Linked Multinational | International group with government ownership |
| `MNC-018` | Emerging-Market Multinational | Group that began in a developing economy |
| `MNC-019` | Consumer Goods Multinational | Global food, household and personal brands |
| `MNC-020` | Pharmaceutical Multinational | Global drug and healthcare companies |
| `MNC-021` | Technology Multinational | Global software, hardware and internet groups |
| `MNC-022` | Automotive Multinational | Global vehicle and parts makers |
| `MNC-023` | Oil and Gas Multinational | Global energy groups |
| `MNC-024` | Mining and Metals Multinational | Global extraction and metals groups |
| `MNC-025` | Chemical Multinational | Global chemical and materials groups |
| `MNC-026` | Industrial and Engineering Multinational | Global machinery and engineering groups |
| `MNC-027` | Construction Multinational | Global contractors |
| `MNC-028` | Telecommunications Multinational | Operators active in several countries |
| `MNC-029` | Retail Multinational | Global store and online retail groups |
| `MNC-030` | Fashion and Luxury Multinational | Global clothing and luxury brands |
| `MNC-031` | Food Service Multinational | Global restaurant and franchise groups |
| `MNC-032` | Hospitality Multinational | Global hotel groups |
| `MNC-033` | Shipping and Logistics Multinational | Global freight and delivery groups |
| `MNC-034` | Aviation Multinational | Global aviation and aerospace groups |
| `MNC-035` | Commodity Trading Multinational | Global traders of energy, metals and crops |
| `MNC-036` | Professional Services Multinational | Global consulting and advisory networks |
| `MNC-037` | Media Multinational | Global entertainment and publishing groups |
| `MNC-038` | Project Office of Foreign Company | Temporary office for one contract or project |
| `MNC-039` | Other Multinational | Does not fit any sub type above |
| `MNC-040` | Unclassified Multinational | Temporary, until the correct sub type is confirmed |

<a id="fin"></a>

## 7. Financial Institution (`FIN`)

Banks, insurers, financial intermediaries and other financial-service providers.

| Code | Sub type | Description |
|---|---|---|
| `FIN-001` | Central Bank | National monetary authority |
| `FIN-002` | Commercial Bank | Bank serving the public and businesses |
| `FIN-003` | Islamic Bank | Bank operating under Shariah principles |
| `FIN-004` | Islamic Banking Window | Shariah-compliant unit of a conventional bank |
| `FIN-005` | Investment Bank | Advisory, underwriting and capital markets |
| `FIN-006` | Private Bank | Bank for wealthy clients |
| `FIN-007` | Digital-Only Bank | Bank without physical branches |
| `FIN-008` | Cooperative Bank | Bank owned by its members |
| `FIN-009` | Savings Bank | Bank focused on household savings |
| `FIN-010` | Postal Bank | Banking through a postal network |
| `FIN-011` | Rural or Agricultural Bank | Bank serving farmers and rural areas |
| `FIN-012` | Development Bank | Finances economic development |
| `FIN-013` | Multilateral Development Bank | Development bank owned by several countries |
| `FIN-014` | Export-Import Bank | Supports a country's foreign trade |
| `FIN-015` | Mortgage Bank | Bank specializing in home loans |
| `FIN-016` | Microfinance Bank | Licensed bank serving low-income customers |
| `FIN-017` | Community or Local Bank | Bank serving a limited local area |
| `FIN-018` | Offshore Bank | Bank licensed to serve non-residents |
| `FIN-019` | Foreign Bank Branch | Local branch of a bank based abroad |
| `FIN-020` | Foreign Bank Subsidiary | Locally incorporated unit of a foreign bank |
| `FIN-021` | Correspondent Bank | Bank holding accounts for other banks |
| `FIN-022` | Respondent Bank | Bank using another bank's correspondent services |
| `FIN-023` | State-Owned Bank | Bank controlled by the government |
| `FIN-024` | Custodian Bank | Bank safeguarding client securities |
| `FIN-025` | Clearing and Settlement Bank | Bank settling payments for others |
| `FIN-026` | Bank Holding Company | Company controlling one or more banks |
| `FIN-027` | Financial Holding Company | Company controlling varied financial businesses |
| `FIN-028` | Merchant Bank | Trade finance and corporate advisory |
| `FIN-029` | Trust Company | Licensed provider of trust services |
| `FIN-030` | Building Society | Member-owned savings and home-loan institution |
| `FIN-031` | Credit Union | Member-owned savings and lending institution |
| `FIN-032` | Stock Exchange | Market for trading securities |
| `FIN-033` | Commodity Exchange | Market for trading commodities |
| `FIN-034` | Clearing House | Settles trades between market members |
| `FIN-035` | Central Securities Depository | Holds securities in electronic form |
| `FIN-036` | Deposit Insurance Institution | Protects depositors if a bank fails |
| `FIN-037` | Credit Bureau | Collects and shares credit histories |
| `FIN-038` | Financial Institution under Resolution | Institution under regulatory intervention |
| `FIN-039` | Other Financial Institution | Does not fit any sub type above |
| `FIN-040` | Unclassified Financial Institution | Temporary, until the correct sub type is confirmed |

<a id="nbf"></a>

## 8. Non-Bank Financial Institution (NBFI) (`NBF`)

Non-bank lenders, finance companies, leasing companies and similar entities, where separately classified.

| Code | Sub type | Description |
|---|---|---|
| `NBF-001` | Consumer Finance Company | Personal loans and instalment credit |
| `NBF-002` | Leasing Company | Leases vehicles, equipment or property |
| `NBF-003` | Islamic Leasing (Ijarah) Company | Shariah-compliant leasing |
| `NBF-004` | Modaraba Company | Shariah-compliant profit-sharing business |
| `NBF-005` | Housing Finance Company | Home loans without a banking licence |
| `NBF-006` | Microfinance Institution | Small loans to low-income borrowers |
| `NBF-007` | Agricultural Finance Company | Loans to farmers and agribusiness |
| `NBF-008` | SME Finance Company | Loans to small and medium businesses |
| `NBF-009` | Vehicle Finance Company | Car, truck and motorcycle finance |
| `NBF-010` | Equipment Finance Company | Finance for machinery and tools |
| `NBF-011` | Trade Finance Company | Funds imports, exports and supply chains |
| `NBF-012` | Factoring Company | Buys unpaid invoices at a discount |
| `NBF-013` | Invoice Discounting Platform | Online funding against invoices |
| `NBF-014` | Supply Chain Finance Provider | Early payment to suppliers |
| `NBF-015` | Peer-to-Peer Lending Platform | Connects lenders and borrowers online |
| `NBF-016` | Crowdfunding Platform | Raises money from many contributors |
| `NBF-017` | Digital Lender | App or web-based lending |
| `NBF-018` | Buy Now, Pay Later Provider | Short-term instalment credit at checkout |
| `NBF-019` | Payday Lender | Short-term loans repaid from salary |
| `NBF-020` | Pawnbroker | Loans secured on personal items |
| `NBF-021` | Gold Loan Company | Loans secured on gold |
| `NBF-022` | Credit Card Company | Issues cards without a banking licence |
| `NBF-023` | Student Loan Company | Finances education |
| `NBF-024` | Infrastructure Finance Company | Funds long-term infrastructure |
| `NBF-025` | Venture Debt Provider | Loans to start-ups |
| `NBF-026` | Merchant Cash Advance Provider | Advances repaid from future sales |
| `NBF-027` | Mortgage Refinance Company | Funds mortgage lenders |
| `NBF-028` | Asset Reconstruction Company | Buys and recovers bad loans |
| `NBF-029` | Debt Collection Company | Recovers debts for lenders |
| `NBF-030` | Loan Servicing Company | Administers loans for lenders |
| `NBF-031` | Credit Guarantee Institution | Guarantees loans to encourage lending |
| `NBF-032` | Money Lender | Licensed individual or small lending business |
| `NBF-033` | Chit Fund or Savings Circle Operator | Organized rotating savings schemes |
| `NBF-034` | Investment Finance Company | Non-bank investment and advisory services |
| `NBF-035` | Export Credit Agency | Insures or finances exporters |
| `NBF-036` | Captive Lender | Finance arm of a manufacturer or retailer |
| `NBF-037` | Money Exchange Company | Licensed currency dealer |
| `NBF-038` | Nidhi or Mutual Benefit Company | Lends only to its own members |
| `NBF-039` | Other NBFI | Does not fit any sub type above |
| `NBF-040` | Unclassified NBFI | Temporary, until the correct sub type is confirmed |

<a id="inf"></a>

## 9. Investment Fund (`INF`)

Mutual funds, hedge funds, private equity funds and other investment funds.

| Code | Sub type | Description |
|---|---|---|
| `INF-001` | Open-Ended Mutual Fund | Investors join or leave at any time |
| `INF-002` | Closed-End Fund | Fixed number of units, often traded |
| `INF-003` | Exchange-Traded Fund (ETF) | Fund traded on an exchange |
| `INF-004` | Index Fund | Tracks a market index |
| `INF-005` | Equity Fund | Invests mainly in shares |
| `INF-006` | Bond or Fixed-Income Fund | Invests mainly in debt |
| `INF-007` | Money Market Fund | Invests in short-term, low-risk instruments |
| `INF-008` | Balanced Fund | Mixes shares and bonds |
| `INF-009` | Asset Allocation Fund | Shifts between asset classes |
| `INF-010` | Target-Date Fund | Adjusts risk as a set date approaches |
| `INF-011` | Islamic Fund | Invests under Shariah principles |
| `INF-012` | Sukuk Fund | Invests in Islamic certificates |
| `INF-013` | Commodity Fund | Invests in gold, oil or other commodities |
| `INF-014` | Currency Fund | Invests in foreign currencies |
| `INF-015` | Hedge Fund | Flexible strategies for eligible investors |
| `INF-016` | Fund of Funds | Invests in other funds |
| `INF-017` | Hedge Fund of Funds | Invests in several hedge funds |
| `INF-018` | Private Equity Fund | Buys stakes in private companies |
| `INF-019` | Venture Capital Fund | Invests in start-ups |
| `INF-020` | Growth Equity Fund | Invests in expanding companies |
| `INF-021` | Buyout Fund | Acquires controlling stakes |
| `INF-022` | Private Credit Fund | Lends directly to companies |
| `INF-023` | Distressed Debt Fund | Buys debt of troubled companies |
| `INF-024` | Mezzanine Fund | Finance between debt and equity |
| `INF-025` | Real Estate Fund | Invests in property |
| `INF-026` | Real Estate Investment Trust (REIT) | Holds income-producing property |
| `INF-027` | Infrastructure Fund | Invests in infrastructure projects |
| `INF-028` | Energy Transition Fund | Invests in renewable energy |
| `INF-029` | Impact Fund | Seeks social benefit with financial return |
| `INF-030` | ESG Fund | Applies environmental and social criteria |
| `INF-031` | Agriculture and Timber Fund | Invests in farmland and forests |
| `INF-032` | Digital Asset Fund | Invests in crypto and tokenized assets |
| `INF-033` | Feeder Fund | Invests through a master fund |
| `INF-034` | Master Fund | Pools money from feeder funds |
| `INF-035` | Umbrella Fund | One structure with several sub-funds |
| `INF-036` | Sub-Fund | Separate portfolio within an umbrella fund |
| `INF-037` | Employee Investment Fund | Invests on behalf of a company's staff |
| `INF-038` | Fund in Liquidation | Fund closing and returning money |
| `INF-039` | Other Investment Fund | Does not fit any sub type above |
| `INF-040` | Unclassified Investment Fund | Temporary, until the correct sub type is confirmed |

<a id="iin"></a>

## 10. Institutional Investor (`IIN`)

Pension funds, asset managers, endowments and other institutional investment clients.

| Code | Sub type | Description |
|---|---|---|
| `IIN-001` | Public Pension Investor | Invests government pension assets |
| `IIN-002` | Corporate Pension Investor | Invests a company's pension assets |
| `IIN-003` | Asset Management Company | Manages investments for clients |
| `IIN-004` | Independent Asset Manager | Manager not owned by a bank |
| `IIN-005` | Bank-Owned Asset Manager | Manager belonging to a banking group |
| `IIN-006` | Islamic Asset Manager | Manages Shariah-compliant investments |
| `IIN-007` | Wealth Management Firm | Manages money for wealthy clients |
| `IIN-008` | Single-Family Office | Manages one family's wealth |
| `IIN-009` | Multi-Family Office | Manages several families' wealth |
| `IIN-010` | University Endowment | Invests a university's permanent funds |
| `IIN-011` | Charitable Endowment | Invests a charity's permanent funds |
| `IIN-012` | Religious Endowment (Waqf) | Invests assets dedicated to religious or charitable use |
| `IIN-013` | Hospital Endowment | Invests a hospital's permanent funds |
| `IIN-014` | Insurance Company Investor | Invests insurance reserves |
| `IIN-015` | Reinsurance Investor | Invests reinsurance reserves |
| `IIN-016` | Bank Treasury Investor | Invests a bank's own funds |
| `IIN-017` | Corporate Treasury Investor | Invests a company's surplus cash |
| `IIN-018` | Government Investment Agency | Invests public money |
| `IIN-019` | Municipal Investment Pool | Invests cash for local governments |
| `IIN-020` | Central Bank Reserve Manager | Invests foreign reserves |
| `IIN-021` | Provident Fund Investor | Invests employee savings |
| `IIN-022` | Employee Trust Investor | Invests staff benefit assets |
| `IIN-023` | Hedge Fund Manager | Manages hedge funds |
| `IIN-024` | Private Equity Firm | Manages private equity funds |
| `IIN-025` | Venture Capital Firm | Manages venture funds |
| `IIN-026` | Private Credit Manager | Manages direct lending |
| `IIN-027` | Real Estate Investment Manager | Manages property investments |
| `IIN-028` | Infrastructure Investment Manager | Manages infrastructure investments |
| `IIN-029` | Quantitative Investment Firm | Invests using mathematical models |
| `IIN-030` | Proprietary Trading Firm | Trades with its own money |
| `IIN-031` | Outsourced Chief Investment Officer | Runs investments for institutions |
| `IIN-032` | Foreign Institutional Investor | Overseas institution investing locally |
| `IIN-033` | Qualified Institutional Buyer | Institution meeting a regulatory threshold |
| `IIN-034` | Development Finance Investor | Invests for development goals |
| `IIN-035` | Trade Union Fund Investor | Invests union assets |
| `IIN-036` | Investment Club | Members invest together |
| `IIN-037` | Robo-Advisory Platform | Automated portfolio management |
| `IIN-038` | Nominee Investor | Holds investments for other owners |
| `IIN-039` | Other Institutional Investor | Does not fit any sub type above |
| `IIN-040` | Unclassified Institutional Investor | Temporary, until the correct sub type is confirmed |

<a id="gov"></a>

## 11. Government / Public Sector (`GOV`)

Sovereign governments, ministries, departments and public agencies.

| Code | Sub type | Description |
|---|---|---|
| `GOV-001` | Sovereign Government | National government as a whole |
| `GOV-002` | Office of Head of State | President, monarch or equivalent office |
| `GOV-003` | Office of Head of Government | Prime minister's or equivalent office |
| `GOV-004` | Parliament or Legislature | National law-making body |
| `GOV-005` | Ministry of Finance or Treasury | Manages public money |
| `GOV-006` | Tax and Revenue Authority | Collects taxes |
| `GOV-007` | Customs Authority | Controls imports and exports |
| `GOV-008` | Government Ministry | Any other central ministry |
| `GOV-009` | Government Department | Department within a ministry |
| `GOV-010` | State or Provincial Government | Regional government |
| `GOV-011` | State or Provincial Department | Department of a regional government |
| `GOV-012` | City or Metropolitan Government | Government of a large city |
| `GOV-013` | Municipality | Local town or city council |
| `GOV-014` | District or County Administration | Local administrative office |
| `GOV-015` | Village or Union Council | Smallest unit of local government |
| `GOV-016` | Judiciary and Courts | Courts and court administration |
| `GOV-017` | Public Prosecutor or Attorney Office | Government legal office |
| `GOV-018` | Police Department | Civil law enforcement |
| `GOV-019` | Armed Forces | Military bodies and units |
| `GOV-020` | Border and Immigration Agency | Border control, visas and passports |
| `GOV-021` | Prison and Correctional Service | Prisons and rehabilitation |
| `GOV-022` | Emergency and Fire Service | Fire, rescue and disaster response |
| `GOV-023` | Financial Regulator | Supervises banks, insurers or markets |
| `GOV-024` | Sector Regulator | Supervises energy, telecom or other sectors |
| `GOV-025` | Anti-Corruption Agency | Investigates corruption |
| `GOV-026` | Election Commission | Runs elections |
| `GOV-027` | Audit Institution | Audits public spending |
| `GOV-028` | Statistics Office | Produces official statistics |
| `GOV-029` | Identity and Civil Registry | National ID and civil records |
| `GOV-030` | Land and Property Registry | Records land ownership |
| `GOV-031` | Public Health Agency | Disease control and health programmes |
| `GOV-032` | Education Authority | Runs or oversees public education |
| `GOV-033` | Social Security Agency | Pays benefits and public pensions |
| `GOV-034` | Public Works Agency | Roads, buildings and water works |
| `GOV-035` | Housing Authority | Public housing programmes |
| `GOV-036` | Environment Agency | Environmental protection |
| `GOV-037` | Government Project Unit | Temporary unit for one public project |
| `GOV-038` | Investment and Trade Promotion Agency | Attracts investment and supports exports |
| `GOV-039` | Other Government Entity | Does not fit any sub type above |
| `GOV-040` | Unclassified Government Entity | Temporary, until the correct sub type is confirmed |

<a id="soe"></a>

## 12. State-Owned Enterprise (SOE) (`SOE`)

Commercial enterprises owned or controlled by governments.

| Code | Sub type | Description |
|---|---|---|
| `SOE-001` | Wholly State-Owned Enterprise | Government owns all shares |
| `SOE-002` | Majority State-Owned Enterprise | Government owns more than half |
| `SOE-003` | Minority State-Owned Enterprise | Government holds a significant smaller stake |
| `SOE-004` | Listed State-Owned Enterprise | Government-controlled company on an exchange |
| `SOE-005` | Provincial State-Owned Enterprise | Owned by a regional government |
| `SOE-006` | Municipal Enterprise | Owned by a city or local government |
| `SOE-007` | Statutory Corporation | Created by a specific law |
| `SOE-008` | State Holding Company | Holds government shares in companies |
| `SOE-009` | National Oil Company | State oil and gas producer |
| `SOE-010` | State Gas Company | Gas transmission or distribution |
| `SOE-011` | State Power Generation Company | Produces electricity |
| `SOE-012` | State Power Transmission Company | Runs the national grid |
| `SOE-013` | State Power Distribution Company | Supplies electricity to users |
| `SOE-014` | State Water Company | Water supply and sewerage |
| `SOE-015` | National Airline | State-owned airline |
| `SOE-016` | Airport Company | Runs public airports |
| `SOE-017` | Port Company | Runs sea or dry ports |
| `SOE-018` | National Railway | State rail operator |
| `SOE-019` | Public Transport Company | Buses, metro and city transport |
| `SOE-020` | Highway Company | Builds and operates major roads |
| `SOE-021` | National Shipping Company | State-owned shipping |
| `SOE-022` | Postal Company | National postal service |
| `SOE-023` | State Telecommunications Company | State phone and internet operator |
| `SOE-024` | State Broadcaster | Public radio and television |
| `SOE-025` | State Mining Company | State mineral extraction |
| `SOE-026` | State Steel Company | State metal production |
| `SOE-027` | State Fertilizer Company | State fertilizer production |
| `SOE-028` | State Trading Company | Buys and sells key goods for the state |
| `SOE-029` | State Food and Grain Company | Buys and stores food reserves |
| `SOE-030` | State Pharmaceutical Company | State drug production |
| `SOE-031` | State Defence Company | Makes defence equipment |
| `SOE-032` | State Aerospace Company | Aviation and space |
| `SOE-033` | State Construction Company | Builds public works |
| `SOE-034` | State Real Estate Company | Develops public land |
| `SOE-035` | State Tourism Company | State hotels and tourism |
| `SOE-036` | State Lottery Company | Runs a national lottery |
| `SOE-037` | State Technology Company | Government IT and digital services |
| `SOE-038` | SOE under Privatization | Government is selling its ownership |
| `SOE-039` | Other State-Owned Enterprise (SOE) | Does not fit any sub type above |
| `SOE-040` | Unclassified State-Owned Enterprise (SOE) | Temporary, until the correct sub type is confirmed |

<a id="pio"></a>

## 13. Public International Organization (`PIO`)

Multilateral institutions and intergovernmental organizations.

| Code | Sub type | Description |
|---|---|---|
| `PIO-001` | United Nations Body | Principal UN organ or office |
| `PIO-002` | UN Specialized Agency | Linked agency with its own members |
| `PIO-003` | UN Fund or Programme | UN body for a specific purpose |
| `PIO-004` | UN Peacekeeping Mission | UN field mission |
| `PIO-005` | Regional Political Organization | Groups countries of one region |
| `PIO-006` | Economic Union | Shared economic policy between countries |
| `PIO-007` | Customs Union | Shared external tariffs |
| `PIO-008` | Free Trade Area Secretariat | Administers a trade agreement |
| `PIO-009` | Global Trade Organization | Sets rules for world trade |
| `PIO-010` | International Monetary Institution | Supports monetary stability |
| `PIO-011` | Global Development Institution | Finances development worldwide |
| `PIO-012` | Regional Development Institution | Finances development in one region |
| `PIO-013` | Islamic Intergovernmental Organization | Groups Muslim-majority countries |
| `PIO-014` | Commonwealth or Language-Based Organization | Groups countries by history or language |
| `PIO-015` | Defence Alliance | Military cooperation between countries |
| `PIO-016` | Security Cooperation Organization | Regional security cooperation |
| `PIO-017` | International Court | Settles disputes under international law |
| `PIO-018` | International Criminal Tribunal | Tries international crimes |
| `PIO-019` | Arbitration Institution | Settles disputes outside national courts |
| `PIO-020` | International Police Organization | Supports police cooperation |
| `PIO-021` | Nuclear and Arms Control Body | Monitors weapons agreements |
| `PIO-022` | International Health Organization | Global or regional health |
| `PIO-023` | International Labour Organization | Work and employment standards |
| `PIO-024` | International Food and Agriculture Body | Food security and farming |
| `PIO-025` | Refugee and Migration Body | Supports refugees and migrants |
| `PIO-026` | International Children's Body | Child welfare and rights |
| `PIO-027` | International Education and Culture Body | Education, science and heritage |
| `PIO-028` | International Environment Body | Climate and environment |
| `PIO-029` | International Energy Body | Energy policy and cooperation |
| `PIO-030` | International Commodity Body | Producers or users of one commodity |
| `PIO-031` | International Transport Body | Aviation, maritime or rail rules |
| `PIO-032` | International Telecommunications Body | Spectrum and communications standards |
| `PIO-033` | International Postal Body | Coordinates postal services |
| `PIO-034` | Intellectual Property Body | Patents, trademarks and copyright |
| `PIO-035` | International Standards Body | Technical and weights standards |
| `PIO-036` | International Research Centre | Research run by several governments |
| `PIO-037` | River or Water Basin Commission | Manages shared waters |
| `PIO-038` | Treaty Secretariat | Administers an international agreement |
| `PIO-039` | Other Public International Organization | Does not fit any sub type above |
| `PIO-040` | Unclassified Public International Organization | Temporary, until the correct sub type is confirmed |

<a id="ngo"></a>

## 14. Nonprofit / Non-Governmental Organization (NGO) (`NGO`)

Charities, NGOs, foundations and nonprofit organizations.

| Code | Sub type | Description |
|---|---|---|
| `NGO-001` | Local Charity | Works in one community |
| `NGO-002` | National Charity | Works across one country |
| `NGO-003` | International NGO | Works in several countries |
| `NGO-004` | Country Office of International NGO | Local office of a foreign NGO |
| `NGO-005` | Community-Based Organization | Run by and for a local community |
| `NGO-006` | Grassroots Group | Small volunteer-led group |
| `NGO-007` | Umbrella NGO | Coordinates several NGOs |
| `NGO-008` | Humanitarian Relief Organization | Emergency aid |
| `NGO-009` | Disaster Response Organization | Help after natural disasters |
| `NGO-010` | Refugee Support Organization | Helps displaced people |
| `NGO-011` | Food Security Organization | Food banks and hunger relief |
| `NGO-012` | Poverty Alleviation Organization | Helps people out of poverty |
| `NGO-013` | Microenterprise Support Organization | Helps small entrepreneurs |
| `NGO-014` | Health NGO | Medical and public health services |
| `NGO-015` | Disease-Specific Charity | Focuses on one illness |
| `NGO-016` | Mental Health Charity | Mental health support |
| `NGO-017` | Blood and Organ Donation Organization | Collects and coordinates donations |
| `NGO-018` | Disability Support Organization | Helps people with disabilities |
| `NGO-019` | Education NGO | Schools, literacy and scholarships |
| `NGO-020` | Child Welfare Organization | Protects and supports children |
| `NGO-021` | Orphan Support Organization | Orphanages and orphan sponsorship |
| `NGO-022` | Youth Development Organization | Skills and leadership for young people |
| `NGO-023` | Elderly Care Charity | Supports older people |
| `NGO-024` | Women's Rights Organization | Women's safety and empowerment |
| `NGO-025` | Human Rights Organization | Protects civil and human rights |
| `NGO-026` | Legal Aid Organization | Free or low-cost legal help |
| `NGO-027` | Anti-Trafficking Organization | Fights human trafficking |
| `NGO-028` | Environmental NGO | Conservation and climate action |
| `NGO-029` | Animal Welfare Organization | Protects animals |
| `NGO-030` | Water and Sanitation NGO | Clean water and hygiene |
| `NGO-031` | Housing and Shelter Charity | Homes for people in need |
| `NGO-032` | Rural Development NGO | Improves village livelihoods |
| `NGO-033` | Arts and Culture Nonprofit | Supports arts and heritage |
| `NGO-034` | Sports Development Nonprofit | Sport for social benefit |
| `NGO-035` | Research and Policy Nonprofit | Think tanks and policy studies |
| `NGO-036` | Advocacy and Campaign Group | Works for change in law or policy |
| `NGO-037` | Faith-Inspired NGO | Charity motivated by religious values |
| `NGO-038` | Volunteer Network | Organizes volunteers |
| `NGO-039` | Other Nonprofit or NGO | Does not fit any sub type above |
| `NGO-040` | Unclassified Nonprofit or NGO | Temporary, until the correct sub type is confirmed |

<a id="trs"></a>

## 15. Trust (`TRS`)

Trusts and trust arrangements recognized as customers under applicable law.

| Code | Sub type | Description |
|---|---|---|
| `TRS-001` | Private Family Trust | Holds assets for a family |
| `TRS-002` | Living Trust | Created during the settlor's lifetime |
| `TRS-003` | Testamentary Trust | Created by a will |
| `TRS-004` | Revocable Trust | Settlor can change or cancel it |
| `TRS-005` | Irrevocable Trust | Cannot normally be changed |
| `TRS-006` | Discretionary Trust | Trustees decide how to distribute |
| `TRS-007` | Fixed Interest Trust | Beneficiaries have set shares |
| `TRS-008` | Life Interest Trust | One person benefits for life |
| `TRS-009` | Accumulation Trust | Income is kept and reinvested |
| `TRS-010` | Bare Trust | Beneficiary has full right to the assets |
| `TRS-011` | Minor's Trust | Holds assets until a child is an adult |
| `TRS-012` | Disabled Person's Trust | Supports a person with a disability |
| `TRS-013` | Spendthrift Trust | Limits a beneficiary's direct control |
| `TRS-014` | Education Trust | Pays for education |
| `TRS-015` | Charitable Trust | Supports a charitable purpose |
| `TRS-016` | Religious Trust | Supports a religious purpose |
| `TRS-017` | Waqf Trust | Islamic charitable endowment |
| `TRS-018` | Public Trust | Benefits the general public |
| `TRS-019` | Purpose Trust | Serves a purpose instead of a person |
| `TRS-020` | Unit Trust | Investors hold units |
| `TRS-021` | Investment Trust | Invests on behalf of holders |
| `TRS-022` | Real Estate Trust | Holds property |
| `TRS-023` | Land Trust | Holds title to land |
| `TRS-024` | Business Trust | Runs a business through trustees |
| `TRS-025` | Employee Benefit Trust | Provides staff benefits |
| `TRS-026` | Employee Share Trust | Holds shares for staff |
| `TRS-027` | Gratuity Trust | Pays end-of-service benefits |
| `TRS-028` | Provident Fund Trust | Holds staff savings |
| `TRS-029` | Pension Trust | Holds pension assets |
| `TRS-030` | Insurance Trust | Holds life insurance policies |
| `TRS-031` | Asset Protection Trust | Protects assets from future claims |
| `TRS-032` | Offshore Trust | Set up under another country's law |
| `TRS-033` | Escrow Trust | Holds money until conditions are met |
| `TRS-034` | Securitization Trust | Holds assets backing securities |
| `TRS-035` | Litigation Settlement Trust | Pays compensation claims |
| `TRS-036` | Voting Trust | Trustees vote shares for owners |
| `TRS-037` | Bankruptcy Trust | Holds assets for creditors |
| `TRS-038` | Hybrid Trust | Combines fixed and discretionary features |
| `TRS-039` | Other Trust | Does not fit any sub type above |
| `TRS-040` | Unclassified Trust | Temporary, until the correct sub type is confirmed |

<a id="fdn"></a>

## 16. Foundation (`FDN`)

Private, charitable and other legally recognized foundations.

| Code | Sub type | Description |
|---|---|---|
| `FDN-001` | Private Foundation | Funded by one person or source |
| `FDN-002` | Family Foundation | Funded and led by one family |
| `FDN-003` | Corporate Foundation | Funded by a company |
| `FDN-004` | Community Foundation | Supports a local area from many donors |
| `FDN-005` | Public Foundation | Raises money from the public |
| `FDN-006` | Independent Foundation | Not controlled by its founder |
| `FDN-007` | Operating Foundation | Runs its own programmes |
| `FDN-008` | Grant-Making Foundation | Gives money to other organizations |
| `FDN-009` | Endowed Foundation | Spends income from permanent funds |
| `FDN-010` | Spend-Down Foundation | Plans to spend all funds by a set date |
| `FDN-011` | Government-Established Foundation | Created by a public body |
| `FDN-012` | Bank or Financial Foundation | Created by a financial institution |
| `FDN-013` | International Foundation | Works in several countries |
| `FDN-014` | Foreign Foundation Branch | Local office of a foreign foundation |
| `FDN-015` | Civil Law Foundation | Separate legal entity under civil law |
| `FDN-016` | Private Interest Foundation | Manages family wealth where permitted |
| `FDN-017` | Shareholder Foundation | Owns a controlling stake in a company |
| `FDN-018` | Education Foundation | Supports schools and learning |
| `FDN-019` | Scholarship Foundation | Funds students |
| `FDN-020` | University Foundation | Raises funds for a university |
| `FDN-021` | Research Foundation | Funds scientific research |
| `FDN-022` | Medical Foundation | Supports health and hospitals |
| `FDN-023` | Hospital Foundation | Raises funds for a hospital |
| `FDN-024` | Disease Research Foundation | Funds research into one illness |
| `FDN-025` | Children's Foundation | Supports children |
| `FDN-026` | Women's Foundation | Supports women and girls |
| `FDN-027` | Youth Foundation | Supports young people |
| `FDN-028` | Disability Foundation | Supports people with disabilities |
| `FDN-029` | Arts Foundation | Supports the arts |
| `FDN-030` | Heritage Foundation | Protects culture and history |
| `FDN-031` | Museum Foundation | Supports a museum |
| `FDN-032` | Sports Foundation | Supports sport |
| `FDN-033` | Environmental Foundation | Supports nature and climate |
| `FDN-034` | Animal Foundation | Supports animal welfare |
| `FDN-035` | Religious Foundation | Supports religious causes |
| `FDN-036` | Humanitarian Foundation | Supports emergency relief |
| `FDN-037` | Innovation Foundation | Supports technology and entrepreneurs |
| `FDN-038` | Memorial Foundation | Created in memory of a person or event |
| `FDN-039` | Other Foundation | Does not fit any sub type above |
| `FDN-040` | Unclassified Foundation | Temporary, until the correct sub type is confirmed |

<a id="cop"></a>

## 17. Cooperative / Mutual Organization (`COP`)

Member-owned cooperatives, mutual societies and similar organizations.

| Code | Sub type | Description |
|---|---|---|
| `COP-001` | Consumer Cooperative | Owned by its shoppers |
| `COP-002` | Producer Cooperative | Owned by producers who sell together |
| `COP-003` | Worker Cooperative | Owned by its employees |
| `COP-004` | Purchasing Cooperative | Members buy together for lower prices |
| `COP-005` | Marketing Cooperative | Members market products together |
| `COP-006` | Multi-Stakeholder Cooperative | Several kinds of member |
| `COP-007` | Primary Cooperative | Members are individuals |
| `COP-008` | Secondary Cooperative | Members are other cooperatives |
| `COP-009` | Cooperative Federation | National or regional cooperative body |
| `COP-010` | Agricultural Cooperative | Farmers working together |
| `COP-011` | Dairy Cooperative | Milk producers |
| `COP-012` | Livestock Cooperative | Livestock owners |
| `COP-013` | Fishing Cooperative | Fishers |
| `COP-014` | Forestry Cooperative | Forest owners or workers |
| `COP-015` | Irrigation Cooperative | Shared water for farming |
| `COP-016` | Farm Machinery Cooperative | Shared farm equipment |
| `COP-017` | Seed and Fertilizer Cooperative | Farm input supply |
| `COP-018` | Coffee, Tea or Cocoa Cooperative | Growers of plantation crops |
| `COP-019` | Housing Cooperative | Members own or build homes together |
| `COP-020` | Building Cooperative | Members fund construction |
| `COP-021` | Savings and Credit Cooperative | Members save and borrow |
| `COP-022` | Thrift Society | Encourages member savings |
| `COP-023` | Employee Credit Society | Savings and loans for one employer's staff |
| `COP-024` | Mutual Insurance Society | Insurance owned by policyholders |
| `COP-025` | Mutual Benefit Society | Helps members in hardship |
| `COP-026` | Funeral or Burial Society | Shares funeral costs |
| `COP-027` | Health Cooperative | Member-owned health services |
| `COP-028` | Education Cooperative | Member-owned school or childcare |
| `COP-029` | Energy Cooperative | Member-owned power supply |
| `COP-030` | Water Cooperative | Member-owned water supply |
| `COP-031` | Telecommunications Cooperative | Member-owned phone or internet |
| `COP-032` | Transport Cooperative | Taxi, bus or truck operators |
| `COP-033` | Artisan Cooperative | Craft makers |
| `COP-034` | Women's Cooperative | Owned and run by women |
| `COP-035` | Youth Cooperative | Owned and run by young people |
| `COP-036` | Student Cooperative | Owned and run by students |
| `COP-037` | Platform Cooperative | Member-owned online platform |
| `COP-038` | Social Cooperative | Provides social services or jobs |
| `COP-039` | Other Cooperative | Does not fit any sub type above |
| `COP-040` | Unclassified Cooperative | Temporary, until the correct sub type is confirmed |

<a id="asc"></a>

## 18. Association / Membership Organization (`ASC`)

Trade associations, professional associations, unions and membership bodies.

| Code | Sub type | Description |
|---|---|---|
| `ASC-001` | Trade Association | Represents one industry |
| `ASC-002` | Chamber of Commerce | Represents local businesses |
| `ASC-003` | Bilateral Chamber | Promotes trade between two countries |
| `ASC-004` | Industry Federation | Groups several trade associations |
| `ASC-005` | Employers' Association | Represents employers |
| `ASC-006` | Exporters' Association | Represents exporters |
| `ASC-007` | Manufacturers' Association | Represents producers |
| `ASC-008` | Retailers' or Traders' Association | Represents shop owners and markets |
| `ASC-009` | Small Business Association | Represents small firms |
| `ASC-010` | Farmers' Association | Represents farmers |
| `ASC-011` | Banking Association | Represents banks |
| `ASC-012` | Insurance Association | Represents insurers |
| `ASC-013` | Builders' and Developers' Association | Represents the construction industry |
| `ASC-014` | Transporters' Association | Represents transport operators |
| `ASC-015` | Technology Association | Represents technology firms |
| `ASC-016` | Trade Union | Represents workers in one trade |
| `ASC-017` | Trade Union Federation | Groups several unions |
| `ASC-018` | Public Sector Union | Represents government workers |
| `ASC-019` | Teachers' Association | Represents teachers |
| `ASC-020` | Bar Association | Represents lawyers |
| `ASC-021` | Medical Association | Represents doctors |
| `ASC-022` | Nursing Association | Represents nurses |
| `ASC-023` | Accounting Body | Represents and regulates accountants |
| `ASC-024` | Engineering Body | Represents and regulates engineers |
| `ASC-025` | Architects' Body | Represents architects |
| `ASC-026` | Journalists' or Press Association | Represents the media |
| `ASC-027` | Academic Association | Represents scholars in one field |
| `ASC-028` | Professional Licensing Body | Sets entry standards for a profession |
| `ASC-029` | Alumni Association | Former students of an institution |
| `ASC-030` | Student Association | Current students |
| `ASC-031` | Parent-Teacher Association | Supports a school |
| `ASC-032` | Residents' Association | Represents a neighbourhood |
| `ASC-033` | Homeowners' or Condominium Association | Manages shared property |
| `ASC-034` | Tenants' Association | Represents renters |
| `ASC-035` | Consumer Association | Protects buyers |
| `ASC-036` | Veterans' Association | Former military members |
| `ASC-037` | Diaspora Association | People from one country living abroad |
| `ASC-038` | Women's Business Association | Represents women in business |
| `ASC-039` | Other Association | Does not fit any sub type above |
| `ASC-040` | Unclassified Association | Temporary, until the correct sub type is confirmed |

<a id="edu"></a>

## 19. Educational Institution (`EDU`)

Schools, colleges, universities and other educational organizations.

| Code | Sub type | Description |
|---|---|---|
| `EDU-001` | Nursery or Daycare | Care for very young children |
| `EDU-002` | Kindergarten or Preschool | Education before primary school |
| `EDU-003` | Primary School | First stage of formal schooling |
| `EDU-004` | Middle School | Between primary and secondary |
| `EDU-005` | Secondary or High School | Education for teenagers |
| `EDU-006` | Higher Secondary or Sixth Form College | Prepares students for university |
| `EDU-007` | Boarding School | Students live at the school |
| `EDU-008` | International School | Follows a foreign or global curriculum |
| `EDU-009` | Public School | Funded by the government |
| `EDU-010` | Private School | Funded by fees |
| `EDU-011` | School Chain | Several schools under one owner |
| `EDU-012` | Special Needs School | For students with additional needs |
| `EDU-013` | Religious School or Madrasa | Combines or focuses on religious education |
| `EDU-014` | Military or Cadet School | Education with military training |
| `EDU-015` | Virtual School | Teaches fully online |
| `EDU-016` | Public University | Funded by the government |
| `EDU-017` | Private University | Funded by fees and donations |
| `EDU-018` | Foreign University Campus | Local campus of an overseas university |
| `EDU-019` | Distance Learning University | Teaches mainly at a distance |
| `EDU-020` | Degree College | Undergraduate degrees |
| `EDU-021` | Community College | Local short degrees and courses |
| `EDU-022` | Medical College | Trains doctors |
| `EDU-023` | Nursing School | Trains nurses |
| `EDU-024` | Engineering University | Specializes in engineering |
| `EDU-025` | Business School | Business and management |
| `EDU-026` | Law School | Trains lawyers |
| `EDU-027` | Art and Design School | Creative subjects |
| `EDU-028` | Music and Performing Arts School | Music, dance and drama |
| `EDU-029` | Teacher Training College | Trains teachers |
| `EDU-030` | Agricultural University | Farming and food sciences |
| `EDU-031` | Vocational Institute | Practical job skills |
| `EDU-032` | Technical and Polytechnic Institute | Technical diplomas |
| `EDU-033` | Aviation or Maritime Academy | Trains pilots or seafarers |
| `EDU-034` | Language Centre | Teaches languages |
| `EDU-035` | Tuition or Coaching Centre | Extra lessons and exam preparation |
| `EDU-036` | Corporate Training Provider | Trains company staff |
| `EDU-037` | Examination Board | Sets and marks examinations |
| `EDU-038` | Research Institute | Academic research |
| `EDU-039` | Other Educational Institution | Does not fit any sub type above |
| `EDU-040` | Unclassified Educational Institution | Temporary, until the correct sub type is confirmed |

<a id="hlt"></a>

## 20. Healthcare Institution (`HLT`)

Hospitals, clinics, healthcare networks and medical institutions.

| Code | Sub type | Description |
|---|---|---|
| `HLT-001` | Public Hospital | Funded by the government |
| `HLT-002` | Private Hospital | Owned privately |
| `HLT-003` | Charitable Hospital | Nonprofit hospital |
| `HLT-004` | Teaching Hospital | Linked to a medical school |
| `HLT-005` | Military Hospital | Serves the armed forces |
| `HLT-006` | Hospital Group | Several hospitals under one owner |
| `HLT-007` | General Hospital | Wide range of treatments |
| `HLT-008` | Specialist Hospital | Focuses on one field |
| `HLT-009` | Children's Hospital | Treats children |
| `HLT-010` | Maternity Hospital | Pregnancy and birth |
| `HLT-011` | Cancer Hospital | Cancer treatment |
| `HLT-012` | Heart Hospital | Heart treatment |
| `HLT-013` | Eye Hospital | Eye treatment |
| `HLT-014` | Psychiatric Hospital | Mental illness |
| `HLT-015` | Rehabilitation Centre | Recovery after illness or injury |
| `HLT-016` | Addiction Treatment Centre | Drug and alcohol recovery |
| `HLT-017` | Primary Care Clinic | First point of care |
| `HLT-018` | Specialist Clinic | Outpatient care in one field |
| `HLT-019` | Polyclinic | Several specialties in one place |
| `HLT-020` | Day Surgery Centre | Surgery without an overnight stay |
| `HLT-021` | Dental Clinic | Teeth and gums |
| `HLT-022` | Physiotherapy Centre | Movement and recovery |
| `HLT-023` | Dialysis Centre | Kidney treatment |
| `HLT-024` | Fertility Clinic | Fertility treatment |
| `HLT-025` | Cosmetic and Skin Clinic | Skin and appearance |
| `HLT-026` | Traditional Medicine Clinic | Herbal and traditional treatment |
| `HLT-027` | Emergency and Ambulance Service | Urgent care and transport |
| `HLT-028` | Telemedicine Provider | Remote consultations |
| `HLT-029` | Home Healthcare Provider | Care in the patient's home |
| `HLT-030` | Nursing Home | Long-term care |
| `HLT-031` | Hospice | End-of-life care |
| `HLT-032` | Medical Laboratory | Tests samples |
| `HLT-033` | Diagnostic Imaging Centre | X-ray, CT and MRI |
| `HLT-034` | Blood Bank | Collects and supplies blood |
| `HLT-035` | Hospital Pharmacy | Pharmacy within a healthcare institution |
| `HLT-036` | Medical Research Centre | Clinical and medical research |
| `HLT-037` | Rural Health Centre | Basic care in rural areas |
| `HLT-038` | Mobile Health Unit | Clinic on wheels |
| `HLT-039` | Other Healthcare Institution | Does not fit any sub type above |
| `HLT-040` | Unclassified Healthcare Institution | Temporary, until the correct sub type is confirmed |

<a id="rel"></a>

## 21. Religious Institution (`REL`)

Religious organizations and institutions.

| Code | Sub type | Description |
|---|---|---|
| `REL-001` | Mosque | Muslim place of worship |
| `REL-002` | Church | Christian place of worship |
| `REL-003` | Cathedral | Principal church of a diocese |
| `REL-004` | Hindu Temple | Hindu place of worship |
| `REL-005` | Gurdwara | Sikh place of worship |
| `REL-006` | Synagogue | Jewish place of worship |
| `REL-007` | Buddhist Temple | Buddhist place of worship |
| `REL-008` | Jain Temple | Jain place of worship |
| `REL-009` | Zoroastrian Fire Temple | Zoroastrian place of worship |
| `REL-010` | Baha'i Centre | Baha'i community centre |
| `REL-011` | Taoist or Shinto Shrine | Taoist or Shinto place of worship |
| `REL-012` | Shrine or Pilgrimage Site | Site visited by pilgrims |
| `REL-013` | Interfaith Centre | Shared by several faiths |
| `REL-014` | Monastery | Religious community of monks |
| `REL-015` | Convent | Religious community of nuns |
| `REL-016` | Religious Order | Members follow a shared religious rule |
| `REL-017` | Parish | Local church community |
| `REL-018` | Diocese | Regional church authority |
| `REL-019` | National Religious Authority | Leads a faith in one country |
| `REL-020` | International Religious Body | Leads a faith in several countries |
| `REL-021` | Mosque Committee | Manages a mosque |
| `REL-022` | Temple Trust Board | Manages a temple |
| `REL-023` | Waqf Board | Manages Islamic endowments |
| `REL-024` | Zakat Organization | Collects and distributes zakat |
| `REL-025` | Tithe or Offering Fund | Manages member donations |
| `REL-026` | Missionary Organization | Spreads religious teaching |
| `REL-027` | Religious Publishing House | Religious books and media |
| `REL-028` | Religious Broadcaster | Religious radio, TV or online media |
| `REL-029` | Theological Seminary | Trains religious leaders |
| `REL-030` | Quran or Scripture Institute | Teaches religious texts |
| `REL-031` | Religious Youth Organization | Faith-based youth activities |
| `REL-032` | Religious Women's Organization | Faith-based women's activities |
| `REL-033` | Religious Charity Arm | Charity run by a religious body |
| `REL-034` | Hajj and Umrah Organization | Nonprofit pilgrimage support |
| `REL-035` | Cemetery or Burial Authority | Religious burial grounds |
| `REL-036` | Religious Community Centre | Social and worship space |
| `REL-037` | Religious Certification Body | Halal, kosher and similar approval |
| `REL-038` | House Church or Prayer Group | Small worship group without its own building |
| `REL-039` | Other Religious Institution | Does not fit any sub type above |
| `REL-040` | Unclassified Religious Institution | Temporary, until the correct sub type is confirmed |

<a id="rea"></a>

## 22. Real Estate / Property Entity (`REA`)

Property developers, landlords, property holding companies and real estate businesses.

| Code | Sub type | Description |
|---|---|---|
| `REA-001` | Residential Developer | Builds homes |
| `REA-002` | Commercial Developer | Builds offices and shops |
| `REA-003` | Industrial Developer | Builds factories and warehouses |
| `REA-004` | Mixed-Use Developer | Combines homes, shops and offices |
| `REA-005` | Luxury Property Developer | High-end projects |
| `REA-006` | Affordable Housing Developer | Lower-cost homes |
| `REA-007` | Housing Scheme or Society Developer | Develops planned communities |
| `REA-008` | Land Developer | Prepares land for building |
| `REA-009` | Land Bank Company | Holds land for future use |
| `REA-010` | Holiday and Resort Developer | Builds leisure property |
| `REA-011` | Student Housing Developer | Builds student accommodation |
| `REA-012` | Senior Living Developer | Builds homes for older people |
| `REA-013` | Residential Landlord | Rents out homes |
| `REA-014` | Commercial Landlord | Rents out offices and shops |
| `REA-015` | Industrial Landlord | Rents out factories and warehouses |
| `REA-016` | Agricultural Landlord | Rents out farmland |
| `REA-017` | Property Holding Company | Owns property long term |
| `REA-018` | Property Investment Company | Buys property for income or growth |
| `REA-019` | REIT Management Company | Manages property trusts |
| `REA-020` | Shopping Mall Owner | Owns or runs a mall |
| `REA-021` | Office Building Owner | Owns or runs offices |
| `REA-022` | Hotel Property Owner | Owns hotel buildings |
| `REA-023` | Warehouse Owner | Owns storage buildings |
| `REA-024` | Car Park Owner | Owns or runs parking |
| `REA-025` | Property Management Company | Runs buildings for owners |
| `REA-026` | Facilities Management Company | Cleaning, security and maintenance |
| `REA-027` | Real Estate Agency | Helps buy, sell and rent |
| `REA-028` | Commercial Brokerage | Agent for business property |
| `REA-029` | Online Property Platform | Lists property online |
| `REA-030` | Property Valuation Firm | Estimates property value |
| `REA-031` | Property Auction House | Sells property by auction |
| `REA-032` | Co-Working Space Operator | Shared offices |
| `REA-033` | Short-Term Rental Operator | Holiday and serviced apartments |
| `REA-034` | Property Flipping Business | Buys, improves and resells |
| `REA-035` | Real Estate Crowdfunding Entity | Many investors fund property |
| `REA-036` | Fractional Ownership Company | Shares ownership of one property |
| `REA-037` | Building Management Body | Manages one shared building |
| `REA-038` | Property Project Company | Created for one property project |
| `REA-039` | Other Real Estate Entity | Does not fit any sub type above |
| `REA-040` | Unclassified Real Estate Entity | Temporary, until the correct sub type is confirmed |

<a id="spv"></a>

## 23. Special-Purpose Entity (SPE / SPV) (`SPV`)

Entities established for specific financing, investment or transaction purposes.

| Code | Sub type | Description |
|---|---|---|
| `SPV-001` | Securitization SPV | Issues securities backed by assets |
| `SPV-002` | Mortgage-Backed SPV | Holds home or commercial loans |
| `SPV-003` | Receivables SPV | Holds customer payments due |
| `SPV-004` | Auto Loan SPV | Holds vehicle loans |
| `SPV-005` | Credit Card Receivables SPV | Holds card balances |
| `SPV-006` | Student Loan SPV | Holds education loans |
| `SPV-007` | Lease Receivables SPV | Holds lease payments |
| `SPV-008` | Collateralized Loan Obligation SPV | Holds corporate loans |
| `SPV-009` | Collateralized Debt Obligation SPV | Holds mixed debt |
| `SPV-010` | Asset-Backed Commercial Paper Conduit | Issues short-term debt |
| `SPV-011` | Covered Bond SPV | Guarantees covered bonds |
| `SPV-012` | Sukuk SPV | Issues Islamic certificates |
| `SPV-013` | Bond Issuing SPV | Raises debt for a parent |
| `SPV-014` | Structured Note SPV | Issues tailored investments |
| `SPV-015` | Repackaging SPV | Turns existing assets into new securities |
| `SPV-016` | Project Finance SPV | Builds and owns one project |
| `SPV-017` | Power Project SPV | One power plant |
| `SPV-018` | Renewable Energy SPV | One solar, wind or hydro project |
| `SPV-019` | Toll Road SPV | One road project |
| `SPV-020` | Public-Private Partnership SPV | Delivers a public project |
| `SPV-021` | Oil and Gas Project SPV | One field, pipeline or terminal |
| `SPV-022` | Mining Project SPV | One mine |
| `SPV-023` | Property SPV | Owns one property |
| `SPV-024` | Aircraft Finance SPV | Owns aircraft for lease |
| `SPV-025` | Ship Finance SPV | Owns ships for lease |
| `SPV-026` | Rail Asset SPV | Owns trains or wagons |
| `SPV-027` | Equipment Leasing SPV | Owns leased equipment |
| `SPV-028` | Acquisition SPV | Buys a target company |
| `SPV-029` | Special Purpose Acquisition Company (SPAC) | Listed to find and buy a company |
| `SPV-030` | Co-Investment SPV | Investors join one deal |
| `SPV-031` | Venture Investment SPV | Pools investors into one start-up |
| `SPV-032` | Joint Venture SPV | Holds one shared project |
| `SPV-033` | Risk Transfer SPV | Takes on insurance risk |
| `SPV-034` | Catastrophe Bond SPV | Funds disaster risk |
| `SPV-035` | Orphan SPV | Shares held by a trust, not the sponsor |
| `SPV-036` | Intellectual Property SPV | Holds patents or royalties |
| `SPV-037` | Film Finance SPV | Funds one film or series |
| `SPV-038` | Distressed Asset SPV | Holds bad loans or assets |
| `SPV-039` | Other Special-Purpose Entity | Does not fit any sub type above |
| `SPV-040` | Unclassified Special-Purpose Entity | Temporary, until the correct sub type is confirmed |

<a id="hld"></a>

## 24. Holding Company (`HLD`)

Companies primarily established to own or control other entities or investments.

| Code | Sub type | Description |
|---|---|---|
| `HLD-001` | Pure Holding Company | Only owns shares |
| `HLD-002` | Mixed Holding Company | Owns shares and also trades |
| `HLD-003` | Intermediate Holding Company | Sits between parent and subsidiaries |
| `HLD-004` | Ultimate Holding Company | Top of the group |
| `HLD-005` | Immediate Holding Company | Directly owns a subsidiary |
| `HLD-006` | Operating Holding Company | Manages its subsidiaries actively |
| `HLD-007` | Passive Holding Company | Does not manage its investments |
| `HLD-008` | Personal Holding Company | Owned by one person or a few people |
| `HLD-009` | Family Holding Company | Holds a family's businesses |
| `HLD-010` | Listed Holding Company | Traded on an exchange |
| `HLD-011` | Private Holding Company | Not publicly traded |
| `HLD-012` | Foreign Holding Company | Based in another country |
| `HLD-013` | Offshore Holding Company | Based in an offshore centre |
| `HLD-014` | Regional Holding Company | Holds companies in one region |
| `HLD-015` | Conglomerate Holding Company | Holds unrelated businesses |
| `HLD-016` | Industrial Holding Company | Holds manufacturing companies |
| `HLD-017` | Energy Holding Company | Holds energy companies |
| `HLD-018` | Technology Holding Company | Holds technology companies |
| `HLD-019` | Media Holding Company | Holds media companies |
| `HLD-020` | Retail Holding Company | Holds retail companies |
| `HLD-021` | Healthcare Holding Company | Holds healthcare companies |
| `HLD-022` | Education Holding Company | Holds education companies |
| `HLD-023` | Agriculture Holding Company | Holds farming companies |
| `HLD-024` | Transport Holding Company | Holds transport companies |
| `HLD-025` | Hospitality Holding Company | Holds hotels and restaurants |
| `HLD-026` | Telecommunications Holding Company | Holds telecom companies |
| `HLD-027` | Mining Holding Company | Holds mining companies |
| `HLD-028` | Insurance Holding Company | Holds insurers |
| `HLD-029` | Non-Bank Financial Holding Company | Holds lending and finance firms |
| `HLD-030` | Property-Owning Holding Company | Holds property companies |
| `HLD-031` | Intellectual Property Holding Company | Holds patents and brands |
| `HLD-032` | Asset Holding Company | Holds land, equipment or vehicles |
| `HLD-033` | Investment Holding Company | Holds a portfolio of investments |
| `HLD-034` | Private Equity Holding Company | Holds companies owned by a fund |
| `HLD-035` | Employee-Owned Holding Company | Held for a company's staff |
| `HLD-036` | Franchise Holding Company | Holds franchise businesses |
| `HLD-037` | Dormant Holding Company | Currently inactive |
| `HLD-038` | Newly Formed Holding Company | Created for a restructuring |
| `HLD-039` | Other Holding Company | Does not fit any sub type above |
| `HLD-040` | Unclassified Holding Company | Temporary, until the correct sub type is confirmed |

<a id="jve"></a>

## 25. Partnership / Joint Venture Entity (`JVE`)

Joint ventures and other jointly owned commercial entities not otherwise classified.

| Code | Sub type | Description |
|---|---|---|
| `JVE-001` | Incorporated Joint Venture | Partners form a separate company |
| `JVE-002` | Unincorporated Joint Venture | Partners cooperate by contract only |
| `JVE-003` | Contractual Joint Venture | Based only on an agreement |
| `JVE-004` | Equity Joint Venture | Partners share ownership |
| `JVE-005` | 50:50 Joint Venture | Two partners own equal shares |
| `JVE-006` | Majority-Controlled Joint Venture | One partner has control |
| `JVE-007` | Multi-Party Joint Venture | Three or more partners |
| `JVE-008` | Domestic Joint Venture | All partners from one country |
| `JVE-009` | Local-Foreign Joint Venture | Local and foreign partners |
| `JVE-010` | Public-Private Joint Venture | Government and private partners |
| `JVE-011` | Government-to-Government Joint Venture | Owned by two or more governments |
| `JVE-012` | Corporate-Startup Joint Venture | Large company with a start-up |
| `JVE-013` | University-Industry Joint Venture | Research with commercial use |
| `JVE-014` | NGO-Business Joint Venture | Social goals with business support |
| `JVE-015` | Project-Based Joint Venture | For one project |
| `JVE-016` | Long-Term Joint Venture | No fixed end |
| `JVE-017` | Fixed-Term Joint Venture | Ends on an agreed date |
| `JVE-018` | Construction Consortium | Contractors for one project |
| `JVE-019` | Bidding Consortium | Formed to bid for a contract |
| `JVE-020` | Engineering Consortium | Shared technical work |
| `JVE-021` | Oil and Gas Joint Venture | Shared exploration or production |
| `JVE-022` | Mining Joint Venture | Shared mineral project |
| `JVE-023` | Power Joint Venture | Shared power project |
| `JVE-024` | Renewable Energy Joint Venture | Shared clean energy project |
| `JVE-025` | Infrastructure Joint Venture | Shared roads, ports or similar |
| `JVE-026` | Real Estate Joint Venture | Shared property project |
| `JVE-027` | Manufacturing Joint Venture | Shared production |
| `JVE-028` | Automotive Joint Venture | Shared vehicle production |
| `JVE-029` | Technology Joint Venture | Shared technology development |
| `JVE-030` | Pharmaceutical Joint Venture | Shared drug development |
| `JVE-031` | Agricultural Joint Venture | Shared farming or processing |
| `JVE-032` | Distribution Joint Venture | Shared sales channels |
| `JVE-033` | Retail Joint Venture | Shared stores |
| `JVE-034` | Logistics Joint Venture | Shared transport or storage |
| `JVE-035` | Media Joint Venture | Shared content or production |
| `JVE-036` | Finance Joint Venture | Shared financial service |
| `JVE-037` | Research Joint Venture | Shared research |
| `JVE-038` | Joint Venture under Exit | Partners are ending or selling |
| `JVE-039` | Other Joint Venture | Does not fit any sub type above |
| `JVE-040` | Unclassified Joint Venture | Temporary, until the correct sub type is confirmed |

<a id="pro"></a>

## 26. Professional Practice / Firm (`PRO`)

Law firms, accounting practices, medical practices and other professional organizations.

| Code | Sub type | Description |
|---|---|---|
| `PRO-001` | Law Firm | Legal advice and representation |
| `PRO-002` | Barristers' Chambers | Shared offices for advocates |
| `PRO-003` | Notary Practice | Certifies legal documents |
| `PRO-004` | Patent and Trademark Firm | Intellectual property protection |
| `PRO-005` | Arbitration and Mediation Practice | Resolves disputes |
| `PRO-006` | Audit Firm | Audits financial statements |
| `PRO-007` | Accounting Firm | Prepares accounts |
| `PRO-008` | Tax Advisory Firm | Tax planning and returns |
| `PRO-009` | Payroll Services Firm | Handles staff pay |
| `PRO-010` | Insolvency Practice | Handles failed businesses |
| `PRO-011` | Actuarial Firm | Calculates financial and insurance risk |
| `PRO-012` | Management Consultancy | Improves how organizations work |
| `PRO-013` | Strategy Consultancy | Advises on long-term direction |
| `PRO-014` | Human Resources Consultancy | Staffing and policy advice |
| `PRO-015` | Executive Search Firm | Recruits senior staff |
| `PRO-016` | Financial Advisory Firm | Deals, valuation and funding advice |
| `PRO-017` | Risk and Compliance Consultancy | Regulation and control advice |
| `PRO-018` | Architecture Firm | Designs buildings |
| `PRO-019` | Interior Design Firm | Designs interiors |
| `PRO-020` | Urban Planning Firm | Plans towns and cities |
| `PRO-021` | Engineering Consultancy | Technical design and supervision |
| `PRO-022` | Civil and Structural Engineering Firm | Buildings and infrastructure |
| `PRO-023` | Quantity Surveying Firm | Construction costs |
| `PRO-024` | Land Surveying Firm | Measures and maps land |
| `PRO-025` | Environmental Consultancy | Environmental studies and advice |
| `PRO-026` | Medical Group Practice | Doctors working together |
| `PRO-027` | Dental Group Practice | Dentists working together |
| `PRO-028` | Veterinary Practice | Animal healthcare |
| `PRO-029` | Psychology and Counselling Practice | Mental health professionals |
| `PRO-030` | IT Consultancy | Technology advice |
| `PRO-031` | Cybersecurity Firm | Protects systems and data |
| `PRO-032` | Data and Analytics Firm | Turns data into insight |
| `PRO-033` | Public Relations Firm | Manages public image |
| `PRO-034` | Market Research Firm | Studies customers and markets |
| `PRO-035` | Translation and Interpretation Firm | Language services |
| `PRO-036` | Investigation and Due Diligence Firm | Background and fraud checks |
| `PRO-037` | Education Consultancy | Study and admissions advice |
| `PRO-038` | Immigration Consultancy | Visa and residency advice |
| `PRO-039` | Other Professional Practice | Does not fit any sub type above |
| `PRO-040` | Unclassified Professional Practice | Temporary, until the correct sub type is confirmed |

<a id="swf"></a>

## 27. Sovereign Wealth Fund (`SWF`)

State-owned investment funds, where separately classified.

| Code | Sub type | Description |
|---|---|---|
| `SWF-001` | Commodity-Funded SWF | Funded from oil, gas or minerals |
| `SWF-002` | Non-Commodity SWF | Funded from trade or budget surpluses |
| `SWF-003` | Oil-Funded SWF | Funded from oil income |
| `SWF-004` | Gas-Funded SWF | Funded from gas income |
| `SWF-005` | Mineral-Funded SWF | Funded from mining income |
| `SWF-006` | Reserve-Funded SWF | Funded from foreign reserves |
| `SWF-007` | Privatization-Funded SWF | Funded from sales of state assets |
| `SWF-008` | Fiscal Surplus SWF | Funded from budget surpluses |
| `SWF-009` | Stabilization Fund | Protects the budget from price swings |
| `SWF-010` | Future Generations Fund | Saves wealth for later generations |
| `SWF-011` | Reserve Investment Fund | Seeks higher return on reserves |
| `SWF-012` | Strategic Development Fund | Invests in national priorities |
| `SWF-013` | Pension Reserve Fund | Covers future public pension costs |
| `SWF-014` | Contingency Fund | Kept for national emergencies |
| `SWF-015` | National Investment Holding | Holds state stakes in companies |
| `SWF-016` | Infrastructure SWF | Invests in roads, ports and power |
| `SWF-017` | Technology and Innovation SWF | Invests in new technology |
| `SWF-018` | Energy Transition SWF | Invests in clean energy |
| `SWF-019` | Domestic-Focused SWF | Invests mainly at home |
| `SWF-020` | Internationally Focused SWF | Invests mainly abroad |
| `SWF-021` | Mixed-Mandate SWF | Several objectives |
| `SWF-022` | Federal or National SWF | Owned by the central government |
| `SWF-023` | State or Provincial SWF | Owned by a regional government |
| `SWF-024` | City-Level Wealth Fund | Owned by a city |
| `SWF-025` | Joint Sovereign Fund | Owned by two or more countries |
| `SWF-026` | Central Bank-Managed SWF | Run by the central bank |
| `SWF-027` | Ministry-Managed SWF | Run by a ministry |
| `SWF-028` | Independently Managed SWF | Run by a separate authority |
| `SWF-029` | Externally Managed SWF | Run by outside managers |
| `SWF-030` | SWF Investment Subsidiary | Company through which a fund invests |
| `SWF-031` | SWF Real Estate Arm | Fund's property business |
| `SWF-032` | SWF Private Equity Arm | Fund's private company investments |
| `SWF-033` | SWF Venture Arm | Fund's start-up investments |
| `SWF-034` | SWF Foreign Office | Fund's office abroad |
| `SWF-035` | Islamic SWF | Invests under Shariah principles |
| `SWF-036` | Social Benefit SWF | Income pays for social programmes |
| `SWF-037` | Citizens' Dividend Fund | Pays income to citizens |
| `SWF-038` | Newly Established SWF | Recently created |
| `SWF-039` | Other Sovereign Wealth Fund | Does not fit any sub type above |
| `SWF-040` | Unclassified Sovereign Wealth Fund | Temporary, until the correct sub type is confirmed |

<a id="pen"></a>

## 28. Pension / Retirement Fund (`PEN`)

Organizations or funds established to manage retirement assets.

| Code | Sub type | Description |
|---|---|---|
| `PEN-001` | Public Pension Fund | For the general population |
| `PEN-002` | Civil Servants' Pension Fund | For government employees |
| `PEN-003` | Military Pension Fund | For the armed forces |
| `PEN-004` | Teachers' Pension Fund | For teachers |
| `PEN-005` | Police and Emergency Services Fund | For police, fire and rescue staff |
| `PEN-006` | Judges' Pension Fund | For the judiciary |
| `PEN-007` | Provincial Pension Fund | For regional government staff |
| `PEN-008` | Municipal Pension Fund | For local government staff |
| `PEN-009` | Social Security Fund | National insurance-based benefits |
| `PEN-010` | Old-Age Benefit Fund | Benefits for older workers |
| `PEN-011` | Corporate Pension Fund | For one company's staff |
| `PEN-012` | Multi-Employer Fund | For staff of several employers |
| `PEN-013` | Industry-Wide Fund | For workers in one industry |
| `PEN-014` | Trade Union Pension Fund | For union members |
| `PEN-015` | Professional Body Fund | For members of a profession |
| `PEN-016` | University Staff Fund | For university staff |
| `PEN-017` | Bank Employees' Fund | For bank staff |
| `PEN-018` | Religious Workers' Fund | For clergy and religious staff |
| `PEN-019` | International Organization Staff Fund | For staff of international bodies |
| `PEN-020` | Defined Benefit Plan | Pays a set pension |
| `PEN-021` | Defined Contribution Plan | Pension depends on savings and returns |
| `PEN-022` | Hybrid Plan | Combines both approaches |
| `PEN-023` | Cash Balance Plan | Benefit shown as an account balance |
| `PEN-024` | Occupational Provident Fund | Lump sum from staff and employer savings |
| `PEN-025` | Recognized Provident Fund | Approved by the tax authority |
| `PEN-026` | Gratuity Fund | End-of-service payment |
| `PEN-027` | Superannuation Fund | Employer retirement scheme |
| `PEN-028` | Voluntary Pension Scheme | Personal choice to join |
| `PEN-029` | Individual Retirement Scheme | Personal retirement accounts |
| `PEN-030` | Self-Managed Pension Fund | Run by its own members |
| `PEN-031` | Master Trust | One trust for many employers |
| `PEN-032` | Islamic Pension Fund | Invests under Shariah principles |
| `PEN-033` | Annuity Fund | Pays regular income |
| `PEN-034` | Disability Pension Fund | For people unable to work |
| `PEN-035` | Survivors' and Widows' Fund | For families of deceased members |
| `PEN-036` | Farmers' Pension Fund | For agricultural workers |
| `PEN-037` | Closed Pension Fund | No longer accepts members |
| `PEN-038` | Pension Fund in Wind-Up | Closing and transferring benefits |
| `PEN-039` | Other Pension Fund | Does not fit any sub type above |
| `PEN-040` | Unclassified Pension Fund | Temporary, until the correct sub type is confirmed |

<a id="ins"></a>

## 29. Insurance Entity (`INS`)

Insurance and reinsurance organizations, if not grouped under financial institutions.

| Code | Sub type | Description |
|---|---|---|
| `INS-001` | Life Insurance Company | Covers death and long-term savings |
| `INS-002` | General Insurance Company | Covers property and accidents |
| `INS-003` | Composite Insurer | Both life and general insurance |
| `INS-004` | Health Insurance Company | Covers medical costs |
| `INS-005` | Motor Insurance Company | Covers vehicles |
| `INS-006` | Property Insurance Company | Covers buildings and contents |
| `INS-007` | Marine Insurance Company | Covers ships and cargo |
| `INS-008` | Aviation Insurance Company | Covers aircraft |
| `INS-009` | Travel Insurance Company | Covers trips |
| `INS-010` | Agricultural and Crop Insurer | Covers farms and crops |
| `INS-011` | Livestock Insurer | Covers animals |
| `INS-012` | Credit Insurer | Covers unpaid debts |
| `INS-013` | Trade Credit Insurer | Covers business buyers' defaults |
| `INS-014` | Mortgage Insurer | Covers home loan defaults |
| `INS-015` | Title Insurer | Covers property ownership problems |
| `INS-016` | Surety Company | Guarantees contracts are completed |
| `INS-017` | Liability Insurer | Covers legal claims |
| `INS-018` | Professional Indemnity Insurer | Covers professional mistakes |
| `INS-019` | Cyber Insurer | Covers cyberattacks |
| `INS-020` | Workers' Compensation Insurer | Covers workplace injury |
| `INS-021` | Legal Expenses Insurer | Covers legal costs |
| `INS-022` | Pet Insurer | Covers pets |
| `INS-023` | Microinsurance Provider | Low-cost cover for low incomes |
| `INS-024` | Takaful Operator | Islamic insurance |
| `INS-025` | Retakaful Operator | Islamic reinsurance |
| `INS-026` | Life Reinsurer | Insures life insurers |
| `INS-027` | General Reinsurer | Insures general insurers |
| `INS-028` | Mutual Insurer | Owned by policyholders |
| `INS-029` | State Insurance Company | Owned by the government |
| `INS-030` | Captive Insurer | Insures its own parent group |
| `INS-031` | Digital Insurer | Sells and serves online |
| `INS-032` | Insurance Broker | Finds cover for clients |
| `INS-033` | Reinsurance Broker | Arranges cover for insurers |
| `INS-034` | Insurance Agency | Sells for one or more insurers |
| `INS-035` | Third-Party Administrator | Handles claims for insurers |
| `INS-036` | Loss Adjuster | Assesses claims |
| `INS-037` | Foreign Insurer Branch | Local branch of an overseas insurer |
| `INS-038` | Insurer in Run-Off | No new policies, still paying claims |
| `INS-039` | Other Insurance Entity | Does not fit any sub type above |
| `INS-040` | Unclassified Insurance Entity | Temporary, until the correct sub type is confirmed |

<a id="pay"></a>

## 30. Payment / Electronic Money Institution (`PAY`)

Payment service providers, payment institutions and e-money issuers.

| Code | Sub type | Description |
|---|---|---|
| `PAY-001` | Payment Institution | Licensed to provide payment services |
| `PAY-002` | Small Payment Institution | Below the full licence threshold |
| `PAY-003` | Electronic Money Institution | Issues electronic money |
| `PAY-004` | Small Electronic Money Institution | Below the full licence threshold |
| `PAY-005` | Mobile Money Operator | Money services by phone |
| `PAY-006` | Telecom-Led Mobile Money Provider | Run by a phone company |
| `PAY-007` | Digital Wallet Provider | Stores money or cards in an app |
| `PAY-008` | Prepaid Card Issuer | Issues preloaded cards |
| `PAY-009` | Gift Card Provider | Issues store or gift cards |
| `PAY-010` | Payment Gateway | Connects merchants to payments |
| `PAY-011` | Payment Aggregator | Collects payments for many merchants |
| `PAY-012` | Payment Facilitator | Signs up merchants under its own account |
| `PAY-013` | Merchant Acquirer | Processes card payments for merchants |
| `PAY-014` | Payment Processor | Handles payment transactions |
| `PAY-015` | Point-of-Sale Provider | Supplies payment terminals |
| `PAY-016` | ATM Operator | Independent cash machines |
| `PAY-017` | Card Network | Links issuers and acquirers |
| `PAY-018` | Domestic Payment Switch | Routes payments nationally |
| `PAY-019` | Instant Payment Operator | Real-time payments |
| `PAY-020` | Payment System Operator | Runs shared payment infrastructure |
| `PAY-021` | Bill Payment Provider | Utility and other bill payments |
| `PAY-022` | Payroll Payment Provider | Pays salaries for employers |
| `PAY-023` | Bulk Payment Provider | Pays many people at once |
| `PAY-024` | Money Transfer Operator | Sends money within or across borders |
| `PAY-025` | Remittance Company | Specializes in migrant remittances |
| `PAY-026` | Cross-Border Payment Provider | International business payments |
| `PAY-027` | Foreign Exchange Payment Provider | Currency conversion with payment |
| `PAY-028` | Account Information Provider | Shows accounts from several banks |
| `PAY-029` | Payment Initiation Provider | Starts payments from bank accounts |
| `PAY-030` | Open Banking Platform | Connects banks and apps |
| `PAY-031` | QR Payment Provider | Payments by QR code |
| `PAY-032` | Contactless and Wearable Payment Provider | Payments by device |
| `PAY-033` | Subscription Billing Provider | Repeat payments |
| `PAY-034` | Marketplace Payment Provider | Splits payments between sellers |
| `PAY-035` | Escrow Payment Provider | Holds money until delivery |
| `PAY-036` | Crypto Payment Provider | Accepts digital currencies |
| `PAY-037` | Agent Network Operator | Runs cash-in and cash-out agents |
| `PAY-038` | Transit Payment Provider | Payments for public transport |
| `PAY-039` | Other Payment Institution | Does not fit any sub type above |
| `PAY-040` | Unclassified Payment Institution | Temporary, until the correct sub type is confirmed |

<a id="brk"></a>

## 31. Broker / Dealer (`BRK`)

Securities brokers, investment dealers and similar market participants, if separately classified.

| Code | Sub type | Description |
|---|---|---|
| `BRK-001` | Full-Service Brokerage | Advice, research and trading |
| `BRK-002` | Discount Broker | Low-cost trading without advice |
| `BRK-003` | Online Broker | Trading by app or website |
| `BRK-004` | Institutional Broker | Serves large investors |
| `BRK-005` | Retail Broker | Serves individuals |
| `BRK-006` | Prime Broker | Serves hedge funds |
| `BRK-007` | Introducing Broker | Passes clients to another broker |
| `BRK-008` | Clearing Broker | Settles trades |
| `BRK-009` | Executing Broker | Carries out trades |
| `BRK-010` | Inter-Dealer Broker | Connects dealers |
| `BRK-011` | Agency Broker | Trades only for clients |
| `BRK-012` | Principal Dealer | Trades with its own money |
| `BRK-013` | Primary Dealer | Buys government debt directly |
| `BRK-014` | Market Maker | Always offers to buy and sell |
| `BRK-015` | Equity Broker | Shares |
| `BRK-016` | Bond Broker | Bonds and debt |
| `BRK-017` | Government Securities Dealer | Government debt |
| `BRK-018` | Derivatives Broker | Futures and options |
| `BRK-019` | Commodity Broker | Oil, metals and crops |
| `BRK-020` | Bullion Dealer | Gold and silver |
| `BRK-021` | Foreign Exchange Broker | Currencies |
| `BRK-022` | CFD Broker | Contracts for difference |
| `BRK-023` | Mutual Fund Distributor | Sells funds |
| `BRK-024` | Sukuk and Islamic Securities Broker | Shariah-compliant investments |
| `BRK-025` | Money Market Broker | Short-term funding |
| `BRK-026` | Private Placement Agent | Sells unlisted investments |
| `BRK-027` | Underwriter | Guarantees sales of new securities |
| `BRK-028` | Corporate Finance Adviser | Advises on share issues and deals |
| `BRK-029` | Research House | Investment research |
| `BRK-030` | Copy Trading Platform | Clients follow other traders |
| `BRK-031` | Algorithmic Trading Firm | Trades by computer |
| `BRK-032` | High-Frequency Trading Firm | Very fast computer trading |
| `BRK-033` | Alternative Trading System | Private trading venue |
| `BRK-034` | Crypto Broker | Trades digital assets |
| `BRK-035` | Bank-Owned Broker | Part of a banking group |
| `BRK-036` | Exchange Member Firm | Has direct exchange access |
| `BRK-037` | Foreign Broker Branch | Local branch of an overseas broker |
| `BRK-038` | Broker under Suspension | Restricted by the regulator |
| `BRK-039` | Other Broker or Dealer | Does not fit any sub type above |
| `BRK-040` | Unclassified Broker or Dealer | Temporary, until the correct sub type is confirmed |

<a id="cus"></a>

## 32. Custodian / Securities Services Institution (`CUS`)

Custody providers and securities-services institutions, if separately classified.

| Code | Sub type | Description |
|---|---|---|
| `CUS-001` | Global Custodian | Holds assets in many countries |
| `CUS-002` | Regional Custodian | Holds assets in one region |
| `CUS-003` | Local Custodian | Holds assets in one country |
| `CUS-004` | Sub-Custodian | Acts for another custodian |
| `CUS-005` | Bank Custodian | Custody unit of a bank |
| `CUS-006` | Non-Bank Custodian | Independent custody company |
| `CUS-007` | Direct Custodian | Holds assets directly at the depository |
| `CUS-008` | Self-Clearing Custodian | Settles its own trades |
| `CUS-009` | Mutual Fund Custodian | Holds mutual fund assets |
| `CUS-010` | Pension Fund Custodian | Holds pension assets |
| `CUS-011` | Insurance Asset Custodian | Holds insurers' assets |
| `CUS-012` | Private Equity Custodian | Holds private fund assets |
| `CUS-013` | Real Asset Custodian | Holds property and infrastructure titles |
| `CUS-014` | Physical Securities Vault | Stores paper certificates |
| `CUS-015` | Precious Metals Custodian | Stores gold and silver |
| `CUS-016` | Digital Asset Custodian | Holds crypto assets |
| `CUS-017` | Tokenized Securities Custodian | Holds digital securities |
| `CUS-018` | Islamic Securities Custodian | Holds Shariah-compliant assets |
| `CUS-019` | Government Securities Custodian | Holds government debt |
| `CUS-020` | Fund Depositary | Oversees fund assets |
| `CUS-021` | Fund Administrator | Keeps fund records and values |
| `CUS-022` | Transfer Agent | Keeps investor records |
| `CUS-023` | Share Registrar | Keeps shareholder records |
| `CUS-024` | Paying Agent | Pays interest and dividends |
| `CUS-025` | Fiscal Agent | Acts for a bond issuer |
| `CUS-026` | Bond Trustee | Protects bondholders |
| `CUS-027` | Collateral Agent | Holds assets securing debt |
| `CUS-028` | Escrow Agent | Holds assets for two parties |
| `CUS-029` | Settlement Agent | Completes trades |
| `CUS-030` | Securities Lending Agent | Lends out securities |
| `CUS-031` | Collateral Management Provider | Manages pledged assets |
| `CUS-032` | Corporate Actions Provider | Handles dividends and splits |
| `CUS-033` | Proxy Voting Provider | Handles shareholder votes |
| `CUS-034` | Middle Office Provider | Trade support and control |
| `CUS-035` | Performance Measurement Provider | Measures investment results |
| `CUS-036` | Securities Data Provider | Prices and reference data |
| `CUS-037` | Depositary Receipt Bank | Issues receipts for foreign shares |
| `CUS-038` | Nominee Company | Holds securities in its own name for clients |
| `CUS-039` | Other Securities Services Institution | Does not fit any sub type above |
| `CUS-040` | Unclassified Securities Services Institution | Temporary, until the correct sub type is confirmed |

<a id="utl"></a>

## 33. Utility / Infrastructure Entity (`UTL`)

Utility providers and infrastructure operating entities.

| Code | Sub type | Description |
|---|---|---|
| `UTL-001` | Electricity Generator | Produces power |
| `UTL-002` | Electricity Transmission Operator | Moves power long distances |
| `UTL-003` | Electricity Distributor | Delivers power to users |
| `UTL-004` | Electricity Retailer | Sells power to users |
| `UTL-005` | Vertically Integrated Utility | Produces, moves and sells power |
| `UTL-006` | Independent System Operator | Balances the power grid |
| `UTL-007` | Thermal Power Plant | Coal, oil or gas |
| `UTL-008` | Hydropower Operator | Power from water |
| `UTL-009` | Nuclear Power Operator | Power from nuclear energy |
| `UTL-010` | Solar Farm Operator | Power from sunlight |
| `UTL-011` | Wind Farm Operator | Power from wind |
| `UTL-012` | Biomass or Waste-to-Energy Operator | Power from waste |
| `UTL-013` | Geothermal Operator | Power from underground heat |
| `UTL-014` | Battery Storage Operator | Stores electricity |
| `UTL-015` | Mini-Grid Operator | Local power network |
| `UTL-016` | Gas Transmission Operator | Moves gas long distances |
| `UTL-017` | Gas Distributor | Delivers gas to users |
| `UTL-018` | LNG Terminal Operator | Handles liquefied gas |
| `UTL-019` | Oil Pipeline Operator | Moves oil by pipe |
| `UTL-020` | Oil Storage Terminal | Stores oil and fuel |
| `UTL-021` | Water Supply Utility | Delivers clean water |
| `UTL-022` | Wastewater Utility | Collects and treats sewage |
| `UTL-023` | Desalination Plant | Turns seawater into fresh water |
| `UTL-024` | Dam and Reservoir Operator | Stores water |
| `UTL-025` | Irrigation Utility | Water for farming |
| `UTL-026` | District Heating or Cooling Operator | Shared heat or cooling |
| `UTL-027` | Solid Waste Utility | Collects public waste |
| `UTL-028` | Recycling Facility | Processes reusable waste |
| `UTL-029` | Hazardous Waste Facility | Treats dangerous waste |
| `UTL-030` | Telecommunications Tower Company | Owns phone towers |
| `UTL-031` | Fibre Network Operator | Owns broadband cables |
| `UTL-032` | Submarine Cable Operator | Owns undersea cables |
| `UTL-033` | Data Centre Operator | Hosts servers |
| `UTL-034` | Satellite Operator | Owns communication satellites |
| `UTL-035` | Toll Road Operator | Runs paid roads |
| `UTL-036` | Rail Infrastructure Operator | Owns tracks and stations |
| `UTL-037` | Airport Operator | Runs airports |
| `UTL-038` | Seaport Operator | Runs ports |
| `UTL-039` | Other Utility or Infrastructure Entity | Does not fit any sub type above |
| `UTL-040` | Unclassified Utility or Infrastructure Entity | Temporary, until the correct sub type is confirmed |

<a id="dip"></a>

## 34. Diplomatic Mission / Consular Entity (`DIP`)

Embassies, consulates and diplomatic missions.

| Code | Sub type | Description |
|---|---|---|
| `DIP-001` | Embassy | Main diplomatic mission in a country |
| `DIP-002` | High Commission | Embassy between Commonwealth countries |
| `DIP-003` | Consulate General | Major consular office |
| `DIP-004` | Consulate | Consular office |
| `DIP-005` | Vice-Consulate | Smaller consular office |
| `DIP-006` | Honorary Consulate | Led by a part-time consul |
| `DIP-007` | Consular Agency | Limited consular services |
| `DIP-008` | Apostolic Nunciature | Mission of the Holy See |
| `DIP-009` | Permanent Mission to the UN | Represents a country at the UN |
| `DIP-010` | Permanent Mission to Regional Body | Represents a country at a regional body |
| `DIP-011` | Permanent Delegation | Represents a country at an international organization |
| `DIP-012` | Observer Mission | Attends without full membership |
| `DIP-013` | Special Mission | Sent for one purpose |
| `DIP-014` | Interests Section | Works through another country's embassy |
| `DIP-015` | Liaison Office | Limited diplomatic ties |
| `DIP-016` | Representative Office | Used without full diplomatic relations |
| `DIP-017` | Trade Mission | Promotes trade |
| `DIP-018` | Commercial Section | Trade office of an embassy |
| `DIP-019` | Defence Attache Office | Military relations |
| `DIP-020` | Cultural Section | Culture and education |
| `DIP-021` | Cultural Institute | Government language and culture centre |
| `DIP-022` | Education Section | Study and exchange programmes |
| `DIP-023` | Visa Section | Processes visas |
| `DIP-024` | Visa Application Centre | Outside provider handling visas |
| `DIP-025` | Press and Information Section | Media relations |
| `DIP-026` | Labour Attache Office | Supports citizens working abroad |
| `DIP-027` | Immigration Liaison Office | Migration cooperation |
| `DIP-028` | Development Cooperation Office | Aid programmes |
| `DIP-029` | Science and Technology Section | Research cooperation |
| `DIP-030` | Agricultural Attache Office | Food and farm trade |
| `DIP-031` | Hajj or Pilgrimage Mission | Supports pilgrims |
| `DIP-032` | Diplomatic Residence Account | Costs of an official residence |
| `DIP-033` | Embassy Staff Welfare Fund | Fund for mission staff |
| `DIP-034` | Embassy School | School run by a mission |
| `DIP-035` | Embassy Club | Social club run by a mission |
| `DIP-036` | Embassy Project Account | Money for one project |
| `DIP-037` | Delegation of an International Organization | Country office with diplomatic status |
| `DIP-038` | Mission in Temporary Relocation | Working from another city or country |
| `DIP-039` | Other Diplomatic Entity | Does not fit any sub type above |
| `DIP-040` | Unclassified Diplomatic Entity | Temporary, until the correct sub type is confirmed |

<a id="pol"></a>

## 35. Political Organization (`POL`)

Political parties and eligible political organizations, subject to applicable law.

| Code | Sub type | Description |
|---|---|---|
| `POL-001` | National Political Party | Active across the country |
| `POL-002` | Regional Political Party | Active in one region |
| `POL-003` | Local Political Party | Active in one city or district |
| `POL-004` | Registered Political Party | Registered with the election authority |
| `POL-005` | Unregistered Political Movement | Not yet registered |
| `POL-006` | Parliamentary Party | Has members in parliament |
| `POL-007` | Ruling Party | Leads the government |
| `POL-008` | Opposition Party | Outside the government |
| `POL-009` | Political Alliance | Several parties working together |
| `POL-010` | Newly Formed Party | Recently created |
| `POL-011` | Party Provincial Office | Regional party branch |
| `POL-012` | Party District Office | Local party branch |
| `POL-013` | Party Overseas Chapter | Supporters abroad |
| `POL-014` | Party Youth Wing | Young members |
| `POL-015` | Party Women's Wing | Women members |
| `POL-016` | Party Student Wing | Student members |
| `POL-017` | Party Labour Wing | Worker members |
| `POL-018` | Party Lawyers' Wing | Lawyer members |
| `POL-019` | Party Minority Wing | Minority members |
| `POL-020` | Party Foundation | Education and policy work |
| `POL-021` | Party Think Tank | Policy research |
| `POL-022` | Party Media Wing | Party communications |
| `POL-023` | Party Welfare Wing | Social services |
| `POL-024` | Presidential Campaign | Campaign for head of state |
| `POL-025` | Parliamentary Campaign | Campaign for a national seat |
| `POL-026` | Local Election Campaign | Campaign for a local seat |
| `POL-027` | Independent Candidate Campaign | Candidate without a party |
| `POL-028` | Referendum Campaign | Supports one side of a vote |
| `POL-029` | Election Campaign Account | Separate account required for election spending |
| `POL-030` | Political Action Committee | Raises and spends political money |
| `POL-031` | Political Fundraising Committee | Collects donations |
| `POL-032` | Party Membership Fund | Holds member fees |
| `POL-033` | Public Funding Account | Holds state funding for a party |
| `POL-034` | Issue-Based Movement | Campaigns on one topic |
| `POL-035` | Civic Movement | Citizens seeking political change |
| `POL-036` | Voter Education Organization | Encourages informed voting |
| `POL-037` | Lobbying Organization | Seeks to influence policy |
| `POL-038` | Party under Dissolution | Closing or banned |
| `POL-039` | Other Political Organization | Does not fit any sub type above |
| `POL-040` | Unclassified Political Organization | Temporary, until the correct sub type is confirmed |

<a id="clb"></a>

## 36. Club / Society (`CLB`)

Sports clubs, social clubs and other organized societies.

| Code | Sub type | Description |
|---|---|---|
| `CLB-001` | Sports Club | General sports |
| `CLB-002` | Cricket Club | Cricket |
| `CLB-003` | Football Club | Football |
| `CLB-004` | Hockey Club | Hockey |
| `CLB-005` | Tennis or Racquet Club | Tennis, squash and badminton |
| `CLB-006` | Golf Club | Golf |
| `CLB-007` | Swimming Club | Swimming |
| `CLB-008` | Athletics Club | Running, track and field |
| `CLB-009` | Cycling Club | Cycling |
| `CLB-010` | Martial Arts Club | Karate, judo and similar |
| `CLB-011` | Equestrian or Polo Club | Horse riding and polo |
| `CLB-012` | Sailing or Yacht Club | Boats and sailing |
| `CLB-013` | Motorsport or Automobile Club | Cars and motorcycles |
| `CLB-014` | Shooting or Archery Club | Target sports |
| `CLB-015` | Mountaineering or Hiking Club | Outdoor adventure |
| `CLB-016` | Fitness Club | Member-run gym |
| `CLB-017` | E-Sports or Gaming Club | Competitive video games |
| `CLB-018` | Chess or Board Games Club | Chess and table games |
| `CLB-019` | Social Club | Meeting and leisure |
| `CLB-020` | Country Club | Sports and social facilities |
| `CLB-021` | Gymkhana Club | Traditional members' sports and social club |
| `CLB-022` | Business Club | Networking for business people |
| `CLB-023` | Service Club | Community service by members |
| `CLB-024` | Women's Club | Women members |
| `CLB-025` | Youth Club | Young members |
| `CLB-026` | Senior Citizens' Club | Older members |
| `CLB-027` | Student Society | Students with a shared interest |
| `CLB-028` | Literary Society | Books and writing |
| `CLB-029` | Debating Society | Debate and public speaking |
| `CLB-030` | Music Society | Music |
| `CLB-031` | Drama Society | Theatre |
| `CLB-032` | Art Society | Visual arts |
| `CLB-033` | Photography Club | Photography |
| `CLB-034` | Film Society | Cinema |
| `CLB-035` | Historical Society | Local or national history |
| `CLB-036` | Science or Astronomy Society | Science interests |
| `CLB-037` | Gardening or Horticultural Society | Plants and gardens |
| `CLB-038` | Collectors' Club | Stamps, coins and other collections |
| `CLB-039` | Other Club or Society | Does not fit any sub type above |
| `CLB-040` | Unclassified Club or Society | Temporary, until the correct sub type is confirmed |

<a id="agr"></a>

## 37. Agricultural / Farming Entity (`AGR`)

Farms, agricultural businesses and agribusiness entities not classified elsewhere.

| Code | Sub type | Description |
|---|---|---|
| `AGR-001` | Crop Farm | Grows field crops |
| `AGR-002` | Wheat and Grain Farm | Wheat, maize and other grains |
| `AGR-003` | Rice Farm | Rice |
| `AGR-004` | Cotton Farm | Cotton |
| `AGR-005` | Sugarcane Farm | Sugarcane |
| `AGR-006` | Vegetable Farm | Vegetables |
| `AGR-007` | Fruit Orchard | Fruit trees |
| `AGR-008` | Vineyard | Grapes |
| `AGR-009` | Date or Palm Plantation | Dates and palm products |
| `AGR-010` | Tea or Coffee Plantation | Tea or coffee |
| `AGR-011` | Rubber Plantation | Rubber |
| `AGR-012` | Tobacco Farm | Tobacco |
| `AGR-013` | Oilseed Farm | Sunflower, canola and soybean |
| `AGR-014` | Pulse Farm | Lentils, beans and chickpeas |
| `AGR-015` | Spice and Herb Farm | Spices and medicinal plants |
| `AGR-016` | Flower Farm | Flowers |
| `AGR-017` | Plant Nursery | Young plants and trees |
| `AGR-018` | Greenhouse Farm | Crops grown under cover |
| `AGR-019` | Hydroponic or Vertical Farm | Crops grown without soil |
| `AGR-020` | Organic Farm | Certified organic production |
| `AGR-021` | Mixed Farm | Crops and animals |
| `AGR-022` | Dairy Farm | Milk |
| `AGR-023` | Cattle Farm | Beef cattle |
| `AGR-024` | Sheep and Goat Farm | Sheep and goats |
| `AGR-025` | Poultry Farm | Chickens and eggs |
| `AGR-026` | Hatchery | Hatches chicks or fish |
| `AGR-027` | Fish Farm | Raises fish |
| `AGR-028` | Shrimp Farm | Raises shrimp |
| `AGR-029` | Beekeeping Business | Honey |
| `AGR-030` | Silk Production Business | Silkworms |
| `AGR-031` | Forestry Business | Timber and forests |
| `AGR-032` | Seed Company | Produces seeds |
| `AGR-033` | Animal Feed Producer | Feed for livestock |
| `AGR-034` | Grain Storage Business | Silos and grain stores |
| `AGR-035` | Cold Storage for Produce | Keeps produce fresh |
| `AGR-036` | Farm Machinery Contractor | Hires out equipment and operators |
| `AGR-037` | Agricultural Commodity Trader | Buys and sells crops |
| `AGR-038` | Contract Farming Company | Farmers produce under contract |
| `AGR-039` | Other Agricultural Entity | Does not fit any sub type above |
| `AGR-040` | Unclassified Agricultural Entity | Temporary, until the correct sub type is confirmed |

<a id="pbo"></a>

## 38. Public Benefit / Development Organization (`PBO`)

Development agencies and public-benefit entities not classified elsewhere.

| Code | Sub type | Description |
|---|---|---|
| `PBO-001` | National Development Agency | Leads development in one country |
| `PBO-002` | Bilateral Aid Agency | Aid from one government |
| `PBO-003` | Regional Development Agency | Develops one region |
| `PBO-004` | Rural Support Programme | Helps rural communities |
| `PBO-005` | Urban Development Body | Improves towns and cities |
| `PBO-006` | Economic Development Corporation | Attracts jobs and investment |
| `PBO-007` | Small Business Support Agency | Helps small firms |
| `PBO-008` | Export Development Body | Supports exporters |
| `PBO-009` | Skills Development Body | Job training |
| `PBO-010` | Employment Promotion Body | Helps people find work |
| `PBO-011` | Poverty Reduction Fund | Pays for anti-poverty work |
| `PBO-012` | Social Safety Net Programme | Payments to people in need |
| `PBO-013` | Food Assistance Programme | Food for people in need |
| `PBO-014` | Housing Development Body | Lower-cost homes |
| `PBO-015` | Slum Improvement Body | Better informal settlements |
| `PBO-016` | Community Infrastructure Fund | Local roads, water and schools |
| `PBO-017` | Water Development Body | Water access |
| `PBO-018` | Rural Electrification Body | Power for remote areas |
| `PBO-019` | Renewable Energy Promotion Body | Encourages clean energy |
| `PBO-020` | Climate Resilience Programme | Prepares for climate change |
| `PBO-021` | Conservation Body | Protects nature |
| `PBO-022` | Agricultural Development Body | Helps farmers |
| `PBO-023` | Livestock Development Body | Helps livestock owners |
| `PBO-024` | Fisheries Development Body | Helps fishers |
| `PBO-025` | Health Development Programme | Improves health services |
| `PBO-026` | Vaccination Programme | Prevents disease |
| `PBO-027` | Nutrition Programme | Better diets for children and mothers |
| `PBO-028` | Education Development Body | Improves schooling |
| `PBO-029` | Literacy Programme | Teaches reading and writing |
| `PBO-030` | Women's Empowerment Programme | Opportunities for women |
| `PBO-031` | Youth Programme | Opportunities for young people |
| `PBO-032` | Disability Inclusion Programme | Opportunities for people with disabilities |
| `PBO-033` | Financial Inclusion Body | Better access to finance |
| `PBO-034` | Digital Inclusion Body | Better access to technology |
| `PBO-035` | Social Enterprise | Business with a social purpose |
| `PBO-036` | Donor-Funded Project Entity | Runs a project paid for by donors |
| `PBO-037` | Reconstruction Agency | Rebuilds after conflict or disaster |
| `PBO-038` | Public Benefit Corporation | Company with a legal public purpose |
| `PBO-039` | Other Development Organization | Does not fit any sub type above |
| `PBO-040` | Unclassified Development Organization | Temporary, until the correct sub type is confirmed |

<a id="oth"></a>

## 39. Other Legal Entity / Legal Arrangement (`OTH`)

Other recognized entities or arrangements not covered by an approved category.

| Code | Sub type | Description |
|---|---|---|
| `OTH-001` | Estate of a Deceased Person | Assets being settled after death |
| `OTH-002` | Estate in Administration | Managed by a court-appointed administrator |
| `OTH-003` | Executor Account | Managed under a will |
| `OTH-004` | Heirs' Joint Interest | Property shared by heirs before division |
| `OTH-005` | Hindu Undivided Family | Joint family entity recognized in some countries |
| `OTH-006` | Guardianship Arrangement | Assets managed for a person needing protection |
| `OTH-007` | Court-Appointed Receiver | Controls assets under a court order |
| `OTH-008` | Liquidator | Closes a company |
| `OTH-009` | Administrator in Insolvency | Manages an insolvent business |
| `OTH-010` | Bankruptcy Estate | Assets of a bankrupt person or company |
| `OTH-011` | Creditors' Committee | Represents creditors |
| `OTH-012` | Escrow Arrangement | Money held for two parties |
| `OTH-013` | Nominee Arrangement | Held in one name for another |
| `OTH-014` | Fiduciary Arrangement | Managed for someone else under duty |
| `OTH-015` | Usufruct Arrangement | Right to use another person's property |
| `OTH-016` | Protected Cell Company | One company with separated parts |
| `OTH-017` | Incorporated Cell Company | Cells are separate legal entities |
| `OTH-018` | Series LLC | One company with separate series |
| `OTH-019` | Limited Liability Company Variant | Local company form without a direct match |
| `OTH-020` | European Company (SE) | Company under European Union law |
| `OTH-021` | Economic Interest Grouping | Businesses cooperating under a legal form |
| `OTH-022` | Statutory Body | Created by its own law, not listed elsewhere |
| `OTH-023` | Royal or Crown Entity | Linked to a monarch or crown |
| `OTH-024` | Tribal or Indigenous Entity | Recognized indigenous body |
| `OTH-025` | Community Land Entity | Holds land for a community |
| `OTH-026` | Village Common Fund | Shared village money |
| `OTH-027` | Decentralized Autonomous Organization (DAO) | Online group run by coded rules |
| `OTH-028` | Condominium Sinking Fund | Building repair savings |
| `OTH-029` | Temporary Event Committee | Formed for one event |
| `OTH-030` | Relief Fund | Collects money for one emergency |
| `OTH-031` | Class Action Settlement Fund | Pays claimants |
| `OTH-032` | Prize or Lottery Syndicate | Group sharing winnings |
| `OTH-033` | Informal Savings Group | Members save together |
| `OTH-034` | Staff Welfare Fund | Employee support fund |
| `OTH-035` | Entity in Formation | Legal form not yet complete |
| `OTH-036` | Dissolved Entity with Remaining Assets | Closed but still holds assets |
| `OTH-037` | Foreign Legal Form | No local equivalent |
| `OTH-038` | Unincorporated Body | Group without separate legal status |
| `OTH-039` | Other Legal Entity or Arrangement | Does not fit any sub type above |
| `OTH-040` | Unclassified Legal Entity or Arrangement | Temporary, until the correct sub type is confirmed |

<a id="unc"></a>

## 40. Unclassified / Pending Classification (`UNC`)

Temporary classification pending verification or assignment.

| Code | Sub type | Description |
|---|---|---|
| `UNC-001` | New Customer Pending Review | Not yet classified |
| `UNC-002` | Individual Pending Classification | Known to be a person |
| `UNC-003` | Business Pending Classification | Known to be a business |
| `UNC-004` | Nonprofit Pending Classification | Known to be nonprofit |
| `UNC-005` | Government Entity Pending Classification | Known to be public sector |
| `UNC-006` | Financial Entity Pending Classification | Known to be in finance |
| `UNC-007` | Legal Arrangement Pending Classification | Trust or similar |
| `UNC-008` | Foreign Entity Pending Classification | Based abroad |
| `UNC-009` | Identity Documents Missing | Identity not proven |
| `UNC-010` | Registration Documents Missing | Business papers not provided |
| `UNC-011` | Ownership Information Missing | Owners not known |
| `UNC-012` | Beneficial Owner Verification Pending | Final owners being checked |
| `UNC-013` | Business Activity Unclear | Activity not explained |
| `UNC-014` | Source of Funds Unclear | Origin of money not explained |
| `UNC-015` | Tax Status Pending | Tax details not provided |
| `UNC-016` | Residency Status Pending | Residency not confirmed |
| `UNC-017` | Nationality Verification Pending | Nationality not confirmed |
| `UNC-018` | Licence Verification Pending | Licence being checked |
| `UNC-019` | Address Verification Pending | Address not confirmed |
| `UNC-020` | Authorized Signatory Pending | Signatories not confirmed |
| `UNC-021` | Guardian Verification Pending | Guardian not confirmed |
| `UNC-022` | PEP Screening Pending | Political exposure being checked |
| `UNC-023` | Sanctions Screening Pending | Sanctions lists being checked |
| `UNC-024` | Adverse Media Review Pending | News results being checked |
| `UNC-025` | Enhanced Due Diligence Pending | Deeper checks in progress |
| `UNC-026` | Compliance Approval Pending | Waiting for compliance |
| `UNC-027` | Checker Approval Pending | Waiting for the second approver |
| `UNC-028` | Conflicting Information | Documents do not agree |
| `UNC-029` | Possible Duplicate Customer | May already exist |
| `UNC-030` | Multiple Categories Possible | Fits more than one type |
| `UNC-031` | No Suitable Category | Fits no existing type |
| `UNC-032` | Migrated Customer | Moved from an old system without a type |
| `UNC-033` | Merged Bank Customer | Came from another bank |
| `UNC-034` | Dormant Customer Pending Review | Inactive and unclassified |
| `UNC-035` | Reclassification Requested | Current type is being changed |
| `UNC-036` | Legal Status Changed | Changed legal form |
| `UNC-037` | Data Quality Review | Record contains errors |
| `UNC-038` | Returned for Correction | Sent back by the checker |
| `UNC-039` | Other Pending Reason | Reason not listed above |
| `UNC-040` | Reason Not Recorded | No reason was given for the missing classification |
