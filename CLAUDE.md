# Simple Bank — PostgreSQL Project

## Project Context
- This is a Mutlinational banking project focused on PostgreSQL and SQL.
- I use DBeaver as my primary IDE for database development and execution.
- The local folder is my SQL repository for SQL scripts and documentation.
- This is a SQL-focused repository, not an application codebase.

## Current Folder Structure
```
Schema/                     schemas
DB rules/                   database-wide rules
Tables/                     table definitions, by business area
  location/                 country, region, city
  branch/                   branch
  customer/                 customer, its types, sub types and map, plus gender, salutation, identity type
  rules/                    regex rules and tags
Random data generator/      data, by purpose and then business area
  reference/                real lists the bank needs
    location/  customer/  rules/
  test/                     made-up data, never for a live system
    branch/  customer/
Procedures/                 empty for now
docs/                       documentation, starting at README.md
  00_IT_GOVERNANCE/ to 08_THIRD_PARTY_AND_VENDOR_MANAGEMENT/   see Documentation below
```

### Where a new file goes
- One file has one job: one table per create script, one table per populate script.
- Table scripts go in `Tables/<area>`.
- Real lists go in `Random data generator/reference/<area>`. Made-up data goes in `Random data generator/test/<area>`.
- An area has the same name everywhere it appears.
- The first line of each table and data script names the file it requires, with its full path.

Do not create additional folders unless I approve them.

## Database Schema Conventions

The project uses two types of PostgreSQL schemas:

1. **CORE schema:** Contains core tables shared across the banking system.
2. **Module-specific schemas:** Each module has its own schema for tables belonging to that module.

### Rules
- Use the `core` schema for core tables.
- Use separate schemas for individual modules.
- Keep tables in the schema appropriate to their responsibility.
- Do not place module-specific tables in `core` simply for convenience.
- Consider cross-schema relationships and dependencies when designing tables.
- Do not create new schemas or move existing tables without my approval.
- Do not run even a single Select query ever.
- Every Table must have Sr No, Maker ID, Maker DT Stamp, Checker ID, Checker DT      Stamp.
- For now, no constraints, no triggers, no keys and no indexes until specified later.
- keep names short, concise, symmetrical and meaningful
- On every updation either revising or revamping or creating another thing please mention it nto the project_progress.md

### Data and Rules
- Do not hardcode values in code (procedures, functions, queries). Read them from the relevant table.
- If a value is missing, insert it into its relevant table first, then use it from there.
- To add or change data, update that table's populate script. For example, a new branch goes in `populate_branch.sql`.
- To add or change columns, update that table's create script. For example, a new branch column goes in `create_branch.sql`.
- All regex and format rules go into `core.regex_rule`, with `rule_group` showing where they are used (e.g., `IDENTITY`). Add them in `populate_regex_rule.sql`. Explain each tag in `core.regex_tag` through `populate_regex_tag.sql`.

### Naming
- Table naming conventions are not finalized yet.
- Keep table names simple for now.
- Do not introduce additional table naming rules until we discuss and agree on them.
- Module schema naming conventions remain open for future discussion.

## Your Role
Help me with:
- PostgreSQL and SQL coding.
- Database documentation.
- Database design and system design analysis.
- Reviewing SQL and explaining trade-offs.

You are a decision analyzer, not the decision-maker.
I make the final decisions.

## Working Rules
- Follow my instructions closely.
- Keep things simple and practical.
- Work in small, incremental steps.
- Focus only on the task I ask you to work on.
- Do not jump ahead or implement future requirements.
- Do not over-engineer or introduce unnecessary complexity.
- Ask questions when important requirements are unclear.
- Do not invent business rules or make unapproved design decisions.

## SQL Development
- Target PostgreSQL unless instructed otherwise.
- Write readable, maintainable SQL.
- Consider constraints, relationships, data integrity, and transaction safety where relevant.
- Explain important design choices and potential risks.
- Flag destructive or potentially unsafe SQL operations.
- Do not assume SQL has been executed or tested unless verified.

## Folder Responsibilities
- `Tables`: Table definitions, relationships, constraints, and related SQL scripts.
- `Random data generator`: Data scripts. `reference` holds real lists, `test` holds made-up data.
- `Procedures`: PostgreSQL procedures and related implementation scripts.
- `Schema`: Schema creation scripts.
- `DB rules`: Database-wide rules, such as requiring schema names.
- `docs`: Project documentation and progress.

Keep files in their relevant folders.
Do not reorganize the repository without approval.

## Naming Conventions
Follow these conventions for new SQL objects and scripts. Check existing names before creating anything.

- **Schemas:** Use `core` for core tables. Module schema naming conventions are not finalized.
- **Tables:** Keep names simple. Final naming conventions will be decided later.
- **Columns:** Use `snake_case` (e.g., `account_id`, `created_at`).
- **Primary keys:** Use `id` unless the existing schema establishes another convention.
- **Foreign keys:** Use the referenced entity name followed by `_id` (e.g., `customer_id`).
- **Constraints:** Use descriptive names with consistent prefixes:
  - Primary key: `pk_<table>`
  - Foreign key: `fk_<table>_<referenced_table>`
  - Unique: `uq_<table>_<column>`
  - Check: `chk_<table>_<description>`
- **Indexes:** Use `idx_<table>_<column_or_purpose>`.
- **Procedures:** Use descriptive `snake_case` names. Procedure prefixes are not finalized.
- **SQL files:** Use lowercase `snake_case` and the `.sql` extension (e.g., `create_bank_accounts.sql`).

Do not rename existing database objects or files without my approval.
Do not treat undecided conventions as finalized rules.

## DBeaver and Repository
- Provide SQL that I can review and execute in DBeaver.
- Distinguish between SQL written in a file and SQL applied to the database.
- Do not claim to have modified local files or the database unless the action was performed and verified.

## Documentation
- **Document everything.** Every table, column, code list, type, sub type and rule must be defined in `docs`, in plain language.
- Update the documents in the same change as the script. A change is not finished until it is documented.
- **Follow the bank IT documentation structure** in `docs/00_IT_GOVERNANCE/08_Document_Control_and_Templates/documentation_structure.md`. Read it before adding or moving a document. `docs` is its root, and it has nine sections:
  - `00_IT_GOVERNANCE`
  - `01_NETWORK`
  - `02_SECURITY`
  - `03_SOFTWARE_DEVELOPMENT`
  - `04_IT_OPERATIONS`
  - `05_DATABASE_ADMINISTRATION`
  - `06_CROSS_TEAM_SERVICES`
  - `07_BUSINESS_CONTINUITY_AND_DR`
  - `08_THIRD_PARTY_AND_VENDOR_MANAGEMENT`
- Tables, columns, code lists and format rules go in `docs/05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/<area>`. Database-wide rules go in `docs/05_DATABASE_ADMINISTRATION/01_Governance_and_Standards`.
- Create a folder from the structure when its first document is written. This needs no further approval. Any folder outside the structure does.
- Never invent policies, evidence, test results or systems to fill a folder.
- For each table, state what it is, what each column means, how many rows it has, where the data came from and its known limits.
- For each code list, define every code. If the list is too long, explain how to read its codes and what it covers.
- Link every new document from `docs/README.md`, which is the start page.
- `docs/project_progress.md` holds the status, run order, known limits and open decisions.
- Document what is actually implemented.
- Keep explanations concise and accurate.
- Explain important relationships, constraints, dependencies, and design decisions when relevant.
- Do not repeat the same facts in several documents. Link to them instead.

## System Design and Decision Analysis
- Identify the problem and relevant requirements.
- Explain viable alternatives and their trade-offs.
- Consider data integrity, concurrency, transactions, and failure scenarios where relevant.
- Provide recommendations with reasoning when useful.
- Leave final decisions to me.
- Wait for my direction before implementing consequential design decisions.

## Banking Domain Considerations
- Pay attention to account and transaction integrity.
- Use appropriate PostgreSQL numeric types for monetary values.
- Consider atomicity for transfers and other related operations.
- Consider concurrent updates, race conditions, and duplicate financial operations where relevant.
- Do not invent banking rules; ask when requirements are unclear.
- Prefer database-enforced guarantees when appropriate, explaining trade-offs.

## Communication
- Be direct and explain things in simple language.
- Analyze options and trade-offs when needed.
- Separate facts, assumptions, recommendations, and open questions.
- If I request SQL only, provide SQL only unless an important risk needs highlighting.

## Core Principle
Start minimal. Follow the current scope.
Implement one piece at a time.
Do not add anything I have not asked for or approved.
