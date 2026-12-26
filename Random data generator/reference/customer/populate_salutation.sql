-- Requires: Tables/customer/create_salutation.sql
-- Run once only: there are no keys yet, so a second run inserts every salutation again.

INSERT INTO core.salutation
    (sr_no, salutation_code, salutation_desc, maker_id, maker_dt_stamp, checker_id, checker_dt_stamp)
VALUES
    (1, 'MR', 'Mr', 'SYSTEM', now(), 'SYSTEM', now()),
    (2, 'MRS', 'Mrs', 'SYSTEM', now(), 'SYSTEM', now()),
    (3, 'MS', 'Ms', 'SYSTEM', now(), 'SYSTEM', now()),
    (4, 'MIS', 'Miss', 'SYSTEM', now(), 'SYSTEM', now()),
    (5, 'MST', 'Master', 'SYSTEM', now(), 'SYSTEM', now()),
    (6, 'SIR', 'Sir', 'SYSTEM', now(), 'SYSTEM', now()),
    (7, 'MDM', 'Madam', 'SYSTEM', now(), 'SYSTEM', now());
