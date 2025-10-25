CREATE TABLE IF NOT EXISTS leads (
  id SERIAL PRIMARY KEY,
  channel TEXT CHECK (channel IN ('messenger','whatsapp')) NOT NULL,
  external_user_id TEXT NOT NULL,
  name TEXT,
  phone TEXT,
  last_message TEXT,
  property_code TEXT,
  status TEXT DEFAULT 'new',
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE(channel, external_user_id)
);

CREATE TABLE IF NOT EXISTS properties (
  id SERIAL PRIMARY KEY,
  code TEXT UNIQUE NOT NULL,
  title TEXT NOT NULL,
  price NUMERIC,
  address TEXT,
  city TEXT,
  bedrooms INT,
  bathrooms INT,
  area_m2 INT,
  description_short TEXT,
  description_full TEXT,
  photos JSONB,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);
