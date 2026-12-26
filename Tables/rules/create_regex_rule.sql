-- Requires: Schema/core.sql

CREATE TABLE core.regex_rule (
    sr_no              bigint,
    rule_group         varchar(20),   -- where the rule is used, such as IDENTITY
    rule_tag           varchar(20),   -- described in core.regex_tag
    rule_regex         varchar(200),  -- PostgreSQL regex the tag stands for

    maker_id           varchar(20),
    maker_dt_stamp     timestamptz,
    checker_id         varchar(20),
    checker_dt_stamp   timestamptz
);
