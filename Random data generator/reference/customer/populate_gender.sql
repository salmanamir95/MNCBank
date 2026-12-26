-- Requires: Tables/customer/create_gender.sql
-- Run once only: there are no keys yet, so a second run inserts every gender again.

INSERT INTO core.gender
    (sr_no, gender_code, gender_desc, maker_id, maker_dt_stamp, checker_id, checker_dt_stamp)
VALUES
    (1, 'M', 'Male', 'SYSTEM', now(), 'SYSTEM', now()),
    (2, 'F', 'Female', 'SYSTEM', now(), 'SYSTEM', now()),
    (3, 'T', 'Transgender', 'SYSTEM', now(), 'SYSTEM', now()),
    (4, 'I', 'Intersex', 'SYSTEM', now(), 'SYSTEM', now()),
    (5, 'N', 'Non-binary', 'SYSTEM', now(), 'SYSTEM', now()),
    (6, 'O', 'Other', 'SYSTEM', now(), 'SYSTEM', now()),
    (7, 'U', 'Undisclosed', 'SYSTEM', now(), 'SYSTEM', now());
