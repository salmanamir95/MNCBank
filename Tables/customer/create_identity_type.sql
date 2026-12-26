-- Requires: Schema/core.sql

CREATE TABLE core.identity_type (
    sr_no                 bigint,
    country_code          char(2),       -- empty for documents used worldwide
    identity_code         varchar(10),
    identity_desc         varchar(100),
    identity_char_limit   integer,       -- maximum length of identity_value, without dashes or spaces
    identity_rule         varchar(100),  -- pattern of identity_value, tags are in core.regex_tag

    maker_id              varchar(20),
    maker_dt_stamp        timestamptz,
    checker_id            varchar(20),
    checker_dt_stamp      timestamptz
);
