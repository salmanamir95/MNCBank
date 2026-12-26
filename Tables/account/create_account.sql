-- Requires: Schema/core.sql
-- One row for each account. A customer can have many accounts, and each account belongs to one customer.

CREATE TABLE core.account (
    sr_no                   bigint,
    account_no              varchar(20),
    cif_no                  varchar(20),   -- from core.customer
    branch_code             char(3),       -- from core.branch
    account_category_code   char(3),       -- from core.account_category
    currency_code           char(3),       -- ISO 4217 code, such as PKR
    open_date               date,

    maker_id                varchar(20),
    maker_dt_stamp          timestamptz,
    checker_id              varchar(20),
    checker_dt_stamp        timestamptz
);
