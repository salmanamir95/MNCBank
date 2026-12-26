-- Requires: Schema/core.sql

CREATE TABLE core.customer_sub_type (
    sr_no                bigint,
    customer_type_code   char(3),       -- parent type, from core.customer_type
    sub_type_code        varchar(7),    -- such as IND-001
    sub_type_desc        varchar(100),

    maker_id             varchar(20),
    maker_dt_stamp       timestamptz,
    checker_id           varchar(20),
    checker_dt_stamp     timestamptz
);
