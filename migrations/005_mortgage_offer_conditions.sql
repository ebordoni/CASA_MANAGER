CREATE TABLE mortgage_offer_conditions (
  id TEXT PRIMARY KEY,
  revision INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  title TEXT NOT NULL,
  mortgage_offer_id TEXT NOT NULL REFERENCES mortgage_offers(id) ON DELETE RESTRICT,
  bank_requirement TEXT NOT NULL CHECK(bank_requirement IN ('unverified','yes','no')),
  document_id TEXT REFERENCES documents(id) ON DELETE RESTRICT,
  notes TEXT
);
CREATE INDEX idx_mortgage_condition_offer ON mortgage_offer_conditions(mortgage_offer_id);

CREATE TABLE mortgage_offer_costs (
  id TEXT PRIMARY KEY,
  revision INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  title TEXT NOT NULL,
  mortgage_offer_id TEXT NOT NULL REFERENCES mortgage_offers(id) ON DELETE RESTRICT,
  category TEXT NOT NULL CHECK(category IN ('account_opening','account_fee','transfer','withdrawal','card','other')),
  amount INTEGER CHECK(amount >= 0),
  frequency TEXT NOT NULL CHECK(frequency IN ('unverified','one_off','monthly','quarterly','semiannual','annual','per_use')),
  annual_uses INTEGER CHECK(annual_uses IS NULL OR (frequency = 'per_use' AND annual_uses >= 0 AND annual_uses <= 10000)),
  document_id TEXT REFERENCES documents(id) ON DELETE RESTRICT,
  notes TEXT
);
CREATE INDEX idx_mortgage_cost_offer ON mortgage_offer_costs(mortgage_offer_id);
