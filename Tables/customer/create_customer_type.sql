-- Requires: Schema/core.sql

CREATE TABLE core.customer_type (
    sr_no                bigint,
    customer_type_code   char(3),
    customer_type_desc   varchar(100),

    maker_id             varchar(20),
    maker_dt_stamp       timestamptz,
    checker_id           varchar(20),
    checker_dt_stamp     timestamptz
);
