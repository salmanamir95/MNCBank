-- Requires: Tables/rules/create_regex_tag.sql
-- Explains each tag used in core.regex_rule.
-- Run once only: there are no keys yet, so a second run inserts every row again.

INSERT INTO core.regex_tag
    (sr_no, tag_code, tag_desc, maker_id, maker_dt_stamp, checker_id, checker_dt_stamp)
VALUES
    (1, 'd', 'One digit (0 to 9)', 'SYSTEM', now(), 'SYSTEM', now()),
    (2, 'a', 'One capital letter (A to Z)', 'SYSTEM', now(), 'SYSTEM', now()),
    (3, 'x', 'One digit or capital letter', 'SYSTEM', now(), 'SYSTEM', now()),
    (4, '[', 'Start of an optional part', 'SYSTEM', now(), 'SYSTEM', now()),
    (5, ']', 'End of an optional part', 'SYSTEM', now(), 'SYSTEM', now()),
    (6, '|', 'Or: either pattern is allowed', 'SYSTEM', now(), 'SYSTEM', now());
