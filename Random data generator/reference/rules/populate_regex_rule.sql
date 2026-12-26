-- Requires: Tables/rules/create_regex_rule.sql
-- IDENTITY: the tags used in core.identity_type.identity_rule. Each tag is explained in core.regex_tag.
-- Translate a pattern one character at a time. A character with no tag here must match exactly.
-- Wrap the result as ^(?: ... )$ so the whole value is compared.
-- Run once only: there are no keys yet, so a second run inserts every row again.

INSERT INTO core.regex_rule
    (sr_no, rule_group, rule_tag, rule_regex, maker_id, maker_dt_stamp, checker_id, checker_dt_stamp)
VALUES
    (1, 'IDENTITY', 'd', '[0-9]', 'SYSTEM', now(), 'SYSTEM', now()),
    (2, 'IDENTITY', 'a', '[A-Z]', 'SYSTEM', now(), 'SYSTEM', now()),
    (3, 'IDENTITY', 'x', '[A-Z0-9]', 'SYSTEM', now(), 'SYSTEM', now()),
    (4, 'IDENTITY', '[', '(?:', 'SYSTEM', now(), 'SYSTEM', now()),
    (5, 'IDENTITY', ']', ')?', 'SYSTEM', now(), 'SYSTEM', now()),
    (6, 'IDENTITY', '|', '|', 'SYSTEM', now(), 'SYSTEM', now());
