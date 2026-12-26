-- Requires: Schema/core.sql

CREATE TABLE core.gender (
    sr_no                bigint,
    gender_code          char(1),
    gender_desc          varchar(50),

    maker_id             varchar(20),
    maker_dt_stamp       timestamptz,
    checker_id           varchar(20),
    checker_dt_stamp     timestamptz
);
