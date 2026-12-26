-- Requires: Schema/core.sql

CREATE TABLE core.country (
    sr_no             bigint,
    country_code      char(2),
    country_name      varchar(100),
    phone_code        varchar(5),

    maker_id          varchar(20),
    maker_dt_stamp    timestamptz,
    checker_id        varchar(20),
    checker_dt_stamp  timestamptz
);
