-- Requires: Schema/core.sql
-- One row for each sub type a customer has. All rows of a customer carry the same customer type.

CREATE TABLE core.customer_type_map (
    sr_no                bigint,
    cif_no               varchar(20),   -- from core.customer
    customer_type_code   char(3),       -- from core.customer_type
    sub_type_code        varchar(7),    -- from core.customer_sub_type

    maker_id             varchar(20),
    maker_dt_stamp       timestamptz,
    checker_id           varchar(20),
    checker_dt_stamp     timestamptz
);
