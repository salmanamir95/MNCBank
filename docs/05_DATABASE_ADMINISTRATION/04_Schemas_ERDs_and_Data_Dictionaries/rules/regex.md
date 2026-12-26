# Format Rules

A format rule describes the shape a value must have, such as "13 digits". All format rules in the project are kept in two tables, so no code has its own copy.

| Table | Rows | Purpose |
|---|---|---|
| `core.regex_rule` | 6 | What each tag means to the database |
| `core.regex_tag` | 6 | What each tag means to people |

| Column | Type | Meaning |
|---|---|---|
| `rule_group` | varchar(20) | Where the rule is used. Only `IDENTITY` so far |
| `rule_tag` | varchar(20) | The tag, such as `d` |
| `rule_regex` | varchar(200) | The PostgreSQL regular expression the tag stands for |

| Column | Type | Meaning |
|---|---|---|
| `tag_code` | varchar(20) | The tag. The same value as `rule_tag` |
| `tag_desc` | varchar(100) | Explanation in plain English |

## The tags

| Tag | Meaning | Regular expression |
|---|---|---|
| `d` | One digit (0 to 9) | `[0-9]` |
| `a` | One capital letter (A to Z) | `[A-Z]` |
| `x` | One digit or capital letter | `[A-Z0-9]` |
| `[` | Start of an optional part | `(?:` |
| `]` | End of an optional part | `)?` |
| `\|` | Or: either pattern is allowed | `\|` |

Any other character in a pattern must match exactly.

## How to read a pattern

| Pattern | Meaning | Example |
|---|---|---|
| `ddddddddddddd` | 13 digits | A Pakistani CNIC |
| `aaddddddd` | Two capital letters, then seven digits | A Pakistani passport |
| `1ddddddddd` | The digit 1, then nine digits | A Saudi national identity card |
| `xxxxxx[x][x][x]` | Six to nine letters or digits | A Seafarer's Identity Document |

Each optional character has its own brackets. `[x][x][x]` allows none, one, two or three characters.

## How a pattern becomes a regular expression

1. Replace each tag with its `rule_regex`.
2. Put `^(?:` before the result and `)$` after it, so the whole value is compared.

For example, `aad[d]` becomes `^(?:[A-Z][A-Z][0-9](?:[0-9])?)$`.

Values must be in capital letters, without dashes or spaces. **No procedure does this comparison yet.** The rules are only stored.

## Adding a rule

1. Add the tag and its regular expression to `populate_regex_rule.sql`, with a `rule_group` that names where it is used.
2. If the tag is new, explain it in `populate_regex_tag.sql`.
3. Describe it in this document.
