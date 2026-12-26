-- Requires: Schema/core.sql

CREATE TABLE core.salutation (
    sr_no              bigint,
    salutation_code    char(3),
    salutation_desc    varchar(50),

    maker_id           varchar(20),
    maker_dt_stamp     timestamptz,
    checker_id         varchar(20),
    checker_dt_stamp   timestamptz
);
