-- Requires: Schema/core.sql

CREATE TABLE core.currency (
    sr_no              bigint,
    currency_code      char(3),
    currency_name      varchar(100),
    minor_unit         smallint,      -- number of decimal places, such as 2 for PKR

    maker_id           varchar(20),
    maker_dt_stamp     timestamptz,
    checker_id         varchar(20),
    checker_dt_stamp   timestamptz
);
