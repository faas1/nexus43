# ExecutiveAI Pro - Plataforma SaaS de IA para Negócios

Plataforma premium de gestão empresarial com IA, dashboard executivo, integração Google Calendar e workspace colaborativo estilo Notion.

## ✨ Recursos Principais

- 🎯 **Dashboard Executivo** - Análise completa de negócios e clientes
- 📅 **Google Calendar** - Sincronização automática de eventos e reuniões
- 🔐 **Autenticação JWT** - Sistema seguro multi-tenant
- 📊 **Workspace** - Editor estilo Notion com páginas, databases e quadros Kanban
- 🤖 **Automação IA** - Detecção automática de novos clientes
- 🌙 **Tema Premium** - Design dark luxuoso com detalhes dourados

## 🚀 Quick Start

### 1️⃣ Instalar Dependências
```bash
npm install
```

### 2️⃣ Configurar Secrets
Adicione no Replit Secrets (ícone 🔒):

**Obrigatórias:**
- `JWT_SECRET` - Chave secreta para autenticação

**Recomendadas (para Workspace + Supabase):**
- `REACT_APP_SUPABASE_URL` - URL do Supabase
- `REACT_APP_SUPABASE_ANON_KEY` - Chave Supabase
- `DATABASE_URL` - String de conexão PostgreSQL

**Opcionais:**
- `GOOGLE_CLIENT_ID` - Google OAuth Client ID
- `GOOGLE_CLIENT_SECRET` - Google OAuth Client Secret
- `GOOGLE_REFRESH_TOKEN` - Google OAuth Refresh Token

### 3️⃣ Configurar Workspace do Supabase
```bash
node setup-replit-import.mjs
```

Este script automaticamente:
- ✅ Cria 3 tabelas workspace (pages, databases, boards)
- ✅ Configura RLS e políticas de segurança
- ✅ Recarrega o schema cache do PostgREST

### 4️⃣ Executar
```bash
npm run dev
```

**Acesse:** http://localhost:5000

**Login padrão:**
- Email: admin@empresa.com
- Senha: 123456

---

## 📚 Documentação

**Setup e Importação:**
- 📖 **QUICK-REFERENCE.md** - Referência rápida (comece aqui!)
- 🤖 **AGENTE-LEIA-ISTO.md** - Guia específico para Agente IA
- 📘 **replit.md** - Documentação completa do projeto
- 🚀 **SETUP_SUPABASE.md** - Guia de configuração do Supabase

**Troubleshooting:**
- Ver pasta `attached_assets/` para diagnósticos detalhados

## 🛠️ Tecnologias

**Frontend:** React 18, TypeScript, Vite, Tailwind CSS, Radix UI  
**Backend:** Express.js, JWT, bcryptjs, Multi-tenant  
**Database:** Supabase PostgreSQL, Drizzle ORM  
**Integrações:** Google Calendar API, WhatsApp Business

## 📁 Estrutura

```
├── src/              # Frontend React + Workspace
├── server/           # Backend Express API
├── shared/           # Schema e types compartilhados
├── replit.md         # Guia principal do projeto
└── SETUP_SUPABASE.md # Guia de configuração Supabase
```

## 🎯 Principais Funcionalidades

### Dashboard Executivo
- Visão geral de clientes e conversas
- Métricas de atendimento em tempo real
- Integração com Google Calendar
- Status de automações ativas

### Workspace Colaborativo
- **Pages** - Documentos estilo Notion com blocos
- **Databases** - Tabelas personalizáveis com múltiplas views
- **Boards** - Quadros Kanban para gestão de tarefas

### Automação
- Detecção automática de novos clientes
- Processamento de mensagens WhatsApp
- Sincronização com Google Calendar
- Notificações em tempo real

## 🚀 Deploy

Projeto pronto para deploy no Replit:
- **Tipo:** VM (servidor persistente)
- **Build:** `npm run build`
- **Run:** `npm start`

Clique em **Deploy** no Replit.

## 📚 Documentação

- **replit.md** - Guia completo do projeto
- **SETUP_SUPABASE.md** - Configuração Supabase em 2 minutos

## 💡 Suporte

Problemas? Verifique:
1. Secrets configuradas corretamente
2. `npm install` executado
3. Workflow "Dev Server" rodando
4. Documentação em `replit.md`

---

✅ **Status:** Funcional e pronto para produção  
🔗 **Replit:** Otimizado para deploy imediato  
📅 **Última atualização:** October 2025
