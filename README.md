# Lince Performance — Next.js

Sistema de gestão de demandas e CRM da Lince Performance.

## ⚠️ Plataforma de Deploy: Railway (não Vercel)

Este projeto usa **Socket.io** para atualizações em tempo real, o que exige um servidor Node.js persistente. O Vercel é serverless e **não suporta** essa arquitetura.

**Use o [Railway](https://railway.app)** para deploy — é simples, tem plano grátis e suporta o projeto completo.

---

## Setup Local

### 1. Instalar dependências
```bash
npm install
```

### 2. Configurar variáveis de ambiente
Crie o arquivo `.env.local` na raiz do projeto:
```env
SUPABASE_URL=https://SEU_PROJETO.supabase.co
SUPABASE_SERVICE_ROLE_KEY=sb_secret_...
```

### 3. Configurar banco de dados
Execute o arquivo `supabase-schema.sql` no SQL Editor do Supabase.

### 4. Rodar
```bash
npm run dev
```
Acesse: http://localhost:3000  
Login: `admin` / `admin`

---

## Deploy no Railway

1. Acesse [railway.app](https://railway.app) e crie uma conta
2. Clique em **New Project → Deploy from GitHub repo**
3. Selecione este repositório
4. Vá em **Variables** e adicione:
   - `SUPABASE_URL`
   - `SUPABASE_SERVICE_ROLE_KEY`
5. O Railway detecta automaticamente o `railway.toml` e faz o deploy

---

## Supabase — Configuração

### Onde encontrar as credenciais:
1. Acesse seu projeto no [supabase.com](https://supabase.com)
2. Vá em **Settings → General** → copie a **Project URL**
3. Vá em **Settings → API Keys** → copie a **Secret key** (sb_secret_...)

### Criar as tabelas:
1. Vá em **SQL Editor → New query**
2. Cole todo o conteúdo do arquivo `supabase-schema.sql`
3. Clique em **Run**
4. Confirme que aparece a tabela de verificação no resultado

---

## Stack

- **Next.js 15** (App Router)
- **TypeScript**
- **Tailwind CSS 3**
- **Socket.io** (tempo real)
- **Supabase** (PostgreSQL)
- **Motion** (animações)
- **Syne + Plus Jakarta Sans** (tipografia)
