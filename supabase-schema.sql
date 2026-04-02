-- ============================================================
-- Lince Performance — Schema completo para Supabase
-- Execute este script inteiro no SQL Editor do Supabase
-- ============================================================

-- 1. REMOVER TABELAS EXISTENTES (ordem importa por causa das FK)
DROP TABLE IF EXISTS panel_items CASCADE;
DROP TABLE IF EXISTS panels CASCADE;
DROP TABLE IF EXISTS task_history CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP TABLE IF EXISTS clients CASCADE;
DROP TABLE IF EXISTS boards CASCADE;
DROP TABLE IF EXISTS sectors CASCADE;
DROP TABLE IF EXISTS collaborators CASCADE;

-- 2. CRIAR TABELAS

CREATE TABLE collaborators (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT,
  sector TEXT,
  role TEXT,
  "isAdmin" BOOLEAN DEFAULT FALSE,
  username TEXT UNIQUE,
  password TEXT,
  "mustChangePassword" BOOLEAN DEFAULT FALSE,
  "createdAt" TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE sectors (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  "createdAt" TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE clients (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT,
  company TEXT,
  status TEXT DEFAULT 'Active',
  "createdAt" TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE boards (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  position INTEGER NOT NULL,
  "createdAt" TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE tasks (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  "clientId" TEXT NOT NULL REFERENCES clients(id) ON DELETE CASCADE,
  sectors JSONB DEFAULT '[]'::jsonb,
  "collaboratorIds" JSONB DEFAULT '[]'::jsonb,
  status TEXT NOT NULL,
  priority TEXT NOT NULL DEFAULT 'Medium',
  description TEXT,
  "createdAt" TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  "completedAt" TIMESTAMP WITH TIME ZONE,
  "isArchived" BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_history (
  id BIGSERIAL PRIMARY KEY,
  "taskId" TEXT NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
  "collaboratorId" TEXT NOT NULL REFERENCES collaborators(id) ON DELETE CASCADE,
  status TEXT NOT NULL,
  timestamp TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE panels (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  "collaboratorId" TEXT NOT NULL REFERENCES collaborators(id) ON DELETE CASCADE,
  "createdAt" TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TABLE panel_items (
  id TEXT PRIMARY KEY,
  "panelId" TEXT NOT NULL REFERENCES panels(id) ON DELETE CASCADE,
  type TEXT NOT NULL DEFAULT 'standard',
  title TEXT NOT NULL,
  content TEXT DEFAULT '',
  checklist JSONB DEFAULT '[]'::jsonb,
  "collaboratorIds" JSONB DEFAULT '[]'::jsonb,
  position INTEGER NOT NULL DEFAULT 0,
  "isArchived" BOOLEAN DEFAULT FALSE,
  "isCompleted" BOOLEAN DEFAULT FALSE,
  "createdAt" TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. DESABILITAR ROW LEVEL SECURITY (necessário para o service_role funcionar)
ALTER TABLE collaborators DISABLE ROW LEVEL SECURITY;
ALTER TABLE sectors DISABLE ROW LEVEL SECURITY;
ALTER TABLE clients DISABLE ROW LEVEL SECURITY;
ALTER TABLE boards DISABLE ROW LEVEL SECURITY;
ALTER TABLE tasks DISABLE ROW LEVEL SECURITY;
ALTER TABLE task_history DISABLE ROW LEVEL SECURITY;
ALTER TABLE panels DISABLE ROW LEVEL SECURITY;
ALTER TABLE panel_items DISABLE ROW LEVEL SECURITY;

-- 4. DADOS INICIAIS

-- Boards (colunas do Kanban)
INSERT INTO boards (id, name, position) VALUES 
  ('b1', 'To Do', 0),
  ('b2', 'In Progress', 1),
  ('b3', 'Review', 2),
  ('b4', 'Done', 3);

-- Admin master (senha: admin)
INSERT INTO collaborators (id, name, email, sector, role, "isAdmin", username, password, "mustChangePassword") VALUES 
  ('admin-master', 'Administrador Master', 'admin@lince.com', 'Diretoria', 'Admin', TRUE, 'admin', '$2b$10$fPMoYspn1smq4UxKa2l1w.yf1REC8pF/1bWg1xjlIJCcDKogec1li', FALSE);

-- Setores padrão
INSERT INTO sectors (id, name) VALUES 
  ('s1', 'Trafego Pago'),
  ('s2', 'Design'),
  ('s3', 'Web Design'),
  ('s4', 'Social Media'),
  ('s5', 'Audiovisual'),
  ('s6', 'CS'),
  ('s7', 'Head Comercial'),
  ('s8', 'Head de Trafego Pago'),
  ('s9', 'SDR'),
  ('s10', 'Closers');

-- Verificação final
SELECT 'collaborators' as tabela, COUNT(*) as registros FROM collaborators
UNION ALL SELECT 'sectors', COUNT(*) FROM sectors
UNION ALL SELECT 'boards', COUNT(*) FROM boards
UNION ALL SELECT 'clients', COUNT(*) FROM clients
UNION ALL SELECT 'tasks', COUNT(*) FROM tasks
UNION ALL SELECT 'panels', COUNT(*) FROM panels
UNION ALL SELECT 'panel_items', COUNT(*) FROM panel_items;
