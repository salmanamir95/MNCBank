-- Requires: Schema/core.sql

CREATE TABLE core.regex_tag (
    sr_no              bigint,
    tag_code           varchar(20),   -- same value as regex_rule.rule_tag
    tag_desc           varchar(100),

    maker_id           varchar(20),
    maker_dt_stamp     timestamptz,
    checker_id         varchar(20),
    checker_dt_stamp   timestamptz
);
