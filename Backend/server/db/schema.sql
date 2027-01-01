CREATE TABLE companies (
  id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name  TEXT NOT NULL
);

CREATE TABLE users (
  id             BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  company_id     BIGINT NOT NULL REFERENCES companies(id),
  email          TEXT NOT NULL UNIQUE,
  password_hash  TEXT NOT NULL
);

CREATE TABLE transactions (
  id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  company_id   BIGINT NOT NULL REFERENCES companies(id),
  txn_date     DATE NOT NULL,
  description  TEXT,
  amount       NUMERIC(14,2) NOT NULL
);

CREATE TABLE invoices (
  id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  company_id   BIGINT NOT NULL REFERENCES companies(id),
  client_name  TEXT NOT NULL,
  amount       NUMERIC(14,2) NOT NULL,
  issue_date   DATE NOT NULL,
  due_date     DATE NOT NULL,
  paid_date    DATE
);

CREATE TABLE bills (
  id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  company_id   BIGINT NOT NULL REFERENCES companies(id),
  vendor_name  TEXT NOT NULL,
  amount       NUMERIC(14,2) NOT NULL,
  due_date     DATE NOT NULL,
  paid_date    DATE
);