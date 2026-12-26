-- Requires: Schema/core.sql

CREATE TABLE core.account_category (
    sr_no                   bigint,
    account_category_code   char(3),
    account_category_desc   varchar(100),

    maker_id                varchar(20),
    maker_dt_stamp          timestamptz,
    checker_id              varchar(20),
    checker_dt_stamp        timestamptz
);
