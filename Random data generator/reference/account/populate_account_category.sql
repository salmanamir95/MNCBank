-- Requires: Tables/account/create_account_category.sql
-- Source: docs/05_DATABASE_ADMINISTRATION/04_Schemas_ERDs_and_Data_Dictionaries/account/account_category.md, which explains what each category covers.
-- Run once only: there are no keys yet, so a second run inserts every account category again.

INSERT INTO core.account_category
    (sr_no, account_category_code, account_category_desc, maker_id, maker_dt_stamp, checker_id, checker_dt_stamp)
VALUES
    (1, 'CUR', 'Current Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (2, 'SAV', 'Savings Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (3, 'CAL', 'Call / Notice Deposit', 'SYSTEM', now(), 'SYSTEM', now()),
    (4, 'TRM', 'Term Deposit', 'SYSTEM', now(), 'SYSTEM', now()),
    (5, 'RET', 'Retirement Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (6, 'WAL', 'Wallet / Prepaid Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (7, 'LON', 'Loan / Financing Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (8, 'REV', 'Revolving Credit Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (9, 'CRD', 'Credit Card Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (10, 'TRF', 'Trade Finance Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (11, 'INV', 'Investment Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (12, 'SEC', 'Securities / Custody Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (13, 'ESC', 'Escrow Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (14, 'MRG', 'Margin / Collateral Account', 'SYSTEM', now(), 'SYSTEM', now()),
    (15, 'VOS', 'Vostro / Correspondent Account', 'SYSTEM', now(), 'SYSTEM', now());
