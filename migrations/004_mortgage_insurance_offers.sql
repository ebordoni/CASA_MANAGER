CREATE TABLE mortgage_insurance_offers (
  id TEXT PRIMARY KEY,
  revision INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  title TEXT NOT NULL,
  mortgage_offer_id TEXT NOT NULL REFERENCES mortgage_offers(id) ON DELETE RESTRICT,
  coverage_type TEXT NOT NULL CHECK(coverage_type IN ('fire','life','payment_protection','other')),
  insurer TEXT,
  bank_requirement TEXT NOT NULL CHECK(bank_requirement IN ('unverified','yes','no')),
  premium INTEGER CHECK(premium >= 0),
  premium_frequency TEXT NOT NULL CHECK(premium_frequency IN ('unverified','one_off','monthly','quarterly','semiannual','annual')),
  included_in_taeg TEXT NOT NULL CHECK(included_in_taeg IN ('unverified','yes','no')),
  valid_until TEXT,
  document_id TEXT REFERENCES documents(id) ON DELETE RESTRICT,
  notes TEXT
);
CREATE INDEX idx_mortgage_insurance_offer ON mortgage_insurance_offers(mortgage_offer_id);
CREATE INDEX idx_mortgage_insurance_document ON mortgage_insurance_offers(document_id);
