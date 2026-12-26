-- Requires: Schema/core.sql

CREATE TABLE core.branch (
    sr_no             bigint,
    branch_code       char(3),
    branch_name       varchar(100),

    house_num         varchar(50),
    street            varchar(100),
    block             varchar(100),
    town              varchar(100),
    city_code         varchar(3),
    region_code       varchar(3),
    country_code      char(2),

    maker_id          varchar(20),
    maker_dt_stamp    timestamptz,
    checker_id        varchar(20),
    checker_dt_stamp  timestamptz
);
