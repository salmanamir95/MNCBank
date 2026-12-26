-- Requires: Schema/core.sql

CREATE TABLE core.customer (
    sr_no             bigint,
    cif_no            varchar(20),
    branch_code       char(3),

    salutation        char(3),       -- code only
    first_name        varchar(100),
    middle_name       varchar(100),
    last_name         varchar(100),
    short_name        varchar(50),
    dob               date,
    gender            char(1),       -- code only
    customer_type     char(3),       -- code only

    identity_type     varchar(10),   -- code only
    identity_value    varchar(50),

    mobile_code       varchar(5),
    mobile_num        varchar(20),
    telephone_num     varchar(20),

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
