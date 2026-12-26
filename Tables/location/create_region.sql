-- Requires: Schema/core.sql

CREATE TABLE core.region (
    sr_no              bigint,
    country_code       char(2),
    region_code        varchar(3),
    region_name        varchar(100),

    maker_id           varchar(20),
    maker_dt_stamp     timestamptz,
    checker_id         varchar(20),
    checker_dt_stamp   timestamptz
);
