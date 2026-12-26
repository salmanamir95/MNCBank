-- Requires: Schema/core.sql

CREATE TABLE core.city (
    sr_no              bigint,
    country_code       char(2),
    region_code        varchar(3),
    city_code          varchar(3),
    city_name          varchar(100),

    maker_id           varchar(20),
    maker_dt_stamp     timestamptz,
    checker_id         varchar(20),
    checker_dt_stamp   timestamptz
);
