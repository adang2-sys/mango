-- An API token that only reads: /api answers it what it would answer the account, and refuses
-- with 403 anything that would change something. Such a token is no app password for the
-- reading-app routes, as KOReader's sync writes.
ALTER TABLE app_passwords ADD COLUMN read_only INTEGER NOT NULL DEFAULT 0;
