
-- Tabela para informações da empresa
CREATE TABLE IF NOT EXISTS company_info (
  id TEXT PRIMARY KEY,
  name TEXT,
  tagline TEXT,
  whatsapp TEXT,
  phone TEXT,
  instagram TEXT,
  email TEXT,
  address TEXT,
  logo_url TEXT,
  theme_bg_color TEXT,
  contact_description TEXT,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Garantir que as novas colunas existam se a tabela já existia
ALTER TABLE company_info ADD COLUMN IF NOT EXISTS logo_url TEXT;
ALTER TABLE company_info ADD COLUMN IF NOT EXISTS theme_bg_color TEXT;
ALTER TABLE company_info ADD COLUMN IF NOT EXISTS contact_description TEXT;

-- Tabela para os pacotes de viagem
CREATE TABLE IF NOT EXISTS travel_packages (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  subtitle TEXT,
  description TEXT,
  long_description TEXT,
  price TEXT,
  duration TEXT,
  image_url TEXT,
  more_images JSONB DEFAULT '[]'::jsonb,
  contact_link TEXT,
  display_order INTEGER,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Garantir que as novas colunas existam se a tabela já existia
ALTER TABLE travel_packages ADD COLUMN IF NOT EXISTS subtitle TEXT;
ALTER TABLE travel_packages ADD COLUMN IF NOT EXISTS duration TEXT;
ALTER TABLE travel_packages ADD COLUMN IF NOT EXISTS long_description TEXT;
ALTER TABLE travel_packages ADD COLUMN IF NOT EXISTS more_images JSONB DEFAULT '[]'::jsonb;
ALTER TABLE travel_packages ADD COLUMN IF NOT EXISTS display_order INTEGER;

-- Habilitar RLS (Row Level Security)
ALTER TABLE company_info ENABLE ROW LEVEL SECURITY;
ALTER TABLE travel_packages ENABLE ROW LEVEL SECURITY;

-- Criar políticas para acesso público (Leitura)
CREATE POLICY "Permitir leitura pública de company_info" ON company_info FOR SELECT USING (true);
CREATE POLICY "Permitir leitura pública de travel_packages" ON travel_packages FOR SELECT USING (true);

-- Criar políticas para acesso público (Escrita/Update para o Admin)
-- NOTA: Em produção real, você usaria autenticação. Para este app, permitimos via anon key.
CREATE POLICY "Permitir inserção pública de company_info" ON company_info FOR INSERT WITH CHECK (true);
CREATE POLICY "Permitir update público de company_info" ON company_info FOR UPDATE USING (true);

CREATE POLICY "Permitir inserção pública de travel_packages" ON travel_packages FOR INSERT WITH CHECK (true);
CREATE POLICY "Permitir update público de travel_packages" ON travel_packages FOR UPDATE USING (true);
CREATE POLICY "Permitir exclusão pública de travel_packages" ON travel_packages FOR DELETE USING (true);

-- Tabela para histórico de versões do site
CREATE TABLE IF NOT EXISTS site_versions (
  id BIGSERIAL PRIMARY KEY,
  label TEXT,
  data JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

ALTER TABLE site_versions ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Permitir leitura pública de site_versions" ON site_versions FOR SELECT USING (true);
CREATE POLICY "Permitir inserção pública de site_versions" ON site_versions FOR INSERT WITH CHECK (true);

-- Inserir dados iniciais (opcional, se a tabela estiver vazia)
-- NOTA: O app irá sincronizar os dados automaticamente ao abrir pela primeira vez se estiver vazio.
