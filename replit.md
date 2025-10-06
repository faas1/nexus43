# ExecutiveAI Pro - Plataforma SaaS de IA para Negócios

## 🤖 INSTRUÇÕES CRÍTICAS PARA O AGENTE IA

### ⚡ PRIMEIRA IMPORTAÇÃO DO GITHUB → REPLIT

**SEMPRE execute estes passos na primeira vez:**

1. **Instalar dependências:**
   ```bash
   npm install
   ```

2. **Pedir credenciais do Supabase ao usuário:**
   - Use o tool `ask_secrets` para pedir:
     - `JWT_SECRET` (obrigatório)
     - `REACT_APP_SUPABASE_URL` (opcional, mas recomendado)
     - `REACT_APP_SUPABASE_ANON_KEY` (opcional, mas recomendado)
     - `DATABASE_URL` (opcional, se usar Supabase)

3. **CRÍTICO - Configurar tabelas workspace do Supabase:**
   ```bash
   node setup-replit-import.mjs
   ```
   
   **O que este script faz:**
   - Cria 3 tabelas: workspace_pages, workspace_databases, workspace_boards
   - Configura RLS e políticas de segurança
   - **RECARREGA o schema cache do PostgREST** (sem isso, as tabelas não funcionam!)

4. **Reiniciar o workflow:**
   - Reinicie "Dev Server" para aplicar mudanças

5. **Verificar se está funcionando:**
   - Tire screenshot da aba /workspace
   - Verifique logs do console

### ⚠️ POR QUE ISSO É NECESSÁRIO?

O **PostgREST** (API do Supabase) mantém um **cache do schema**. Quando você cria tabelas novas, ele NÃO detecta automaticamente. Você PRECISA executar:
```sql
NOTIFY pgrst, 'reload schema';
```

O script `setup-replit-import.mjs` faz isso automaticamente.

### 📋 Se Workspace Não Funcionar

Se você ver erro `PGRST205: "Could not find the table in the schema cache"`:
1. Execute: `node setup-replit-import.mjs`
2. Aguarde 10 segundos
3. Reinicie o workflow

**Documentação completa:** `SETUP_SUPABASE.md`

---

## ⚡ Quick Start (Primeira Vez no Replit)

### 1. Instalar Dependências
```bash
npm install
```

### 2. Configurar Secrets
Adicione no painel de Secrets do Replit:
- `JWT_SECRET` (obrigatório) - Qualquer texto longo
- `REACT_APP_SUPABASE_URL` (opcional) - URL do projeto Supabase
- `REACT_APP_SUPABASE_ANON_KEY` (opcional) - Chave anônima Supabase
- `DATABASE_URL` (opcional) - String de conexão PostgreSQL

### 3. Conectar Supabase Workspace (se configurado)
```bash
node reload-workspace-schema.mjs
```

### 4. Iniciar Aplicação
```bash
npm run dev
```

**Aplicação rodando em:** http://localhost:5000

**Login padrão:**
- Email: admin@empresa.com
- Senha: 123456

---

## 📋 Estrutura do Projeto

### Frontend
- React 18 + TypeScript
- Vite (porta 5000)
- Tailwind CSS + Radix UI
- React Router + Zustand

### Backend
- Express.js + TypeScript (porta 3001)
- JWT Authentication
- Multi-tenant support
- Google Calendar integration

### Database
- Supabase (PostgreSQL)
- Tabelas workspace: pages, databases, boards
- Fallback para mock data sem configuração

---

## 🔧 Comandos Úteis

```bash
npm run dev          # Desenvolvimento (frontend + backend)
npm run build        # Build para produção
npm start            # Produção (após build)
npm run client       # Apenas frontend
npm run server       # Apenas backend
```

---

## 🚀 Deploy (Produção)

**Configuração atual:**
- Tipo: VM (servidor sempre ativo)
- Build: `npm run build`
- Run: `npm start`

Clique em **Deploy** no Replit para publicar.

---

## 📚 Documentação

- **SETUP_SUPABASE.md** - Guia de conexão Supabase (2 minutos)
- **README.md** - Apresentação do projeto
- **reload-workspace-schema.mjs** - Script de reload do schema cache

---

## 🆕 Últimas Mudanças

**October 6, 2025 - Setup Completo + Documentação para Próximas Importações**
- ✅ GitHub project successfully imported to Replit
- ✅ 568 npm packages installed
- ✅ JWT_SECRET and Supabase credentials configured
- ✅ Workflow "Dev Server" configured and running on port 5000
- ✅ Backend Express server running on port 3001
- ✅ Frontend Vite dev server with proxy configured
- ✅ **3 tabelas workspace criadas no Supabase:**
  - workspace_pages (páginas e documentos)
  - workspace_databases (tabelas personalizáveis)
  - workspace_boards (quadros Kanban)
- ✅ RLS (Row Level Security) habilitado com políticas públicas
- ✅ Triggers de updated_at configurados
- ✅ Schema cache do PostgREST recarregado
- ✅ Workspace 100% funcional salvando no Supabase
- ✅ **Documentação e scripts criados para futuras importações:**
  - `setup-replit-import.mjs` - Script automático de setup
  - `AGENTE-LEIA-ISTO.md` - Guia específico para Agente IA
  - `QUICK-REFERENCE.md` - Referência rápida
  - `replit.md` atualizado com instruções no topo
  - `SETUP_SUPABASE.md` simplificado
  - `README.md` atualizado com nova estrutura de docs
- ✅ Deployment configured (VM target with npm build + start)
- ✅ Application tested and verified working
- ✅ .gitignore file created for Node.js project

---

## 💡 Troubleshooting Rápido

**Preview não aparece:**
```bash
npm install && npm run dev
```

**Erros WebSocket do Vite:**
- São normais no Replit, ignore

**Workspace não salva no Supabase:**
```bash
node reload-workspace-schema.mjs
```

**Erro 401/404 antes de login:**
- É normal, faça login para resolver

---

## 🎯 Tecnologias Principais

- React 18, TypeScript, Vite
- Express.js, JWT, bcryptjs
- Supabase, PostgreSQL
- Radix UI, Tailwind CSS
- Google Calendar API
- Zustand (workspace state)
- React Query (data fetching)

---

## ⚙️ Configuração Permanente (NÃO ALTERE)

✅ vite.config.ts - allowedHosts: true  
✅ package.json - Scripts configurados  
✅ .replit - Workflow "Dev Server" na porta 5000  
✅ Deployment - VM target, npm build + start  

---

## 📞 Suporte

Se algo não funcionar:
1. Verifique se secrets estão configuradas
2. Execute `npm install`
3. Reinicie o workflow
4. Leia `SETUP_SUPABASE.md` se usar Supabase

---

**Status:** ✅ Funcional e pronto para uso  
**Última atualização:** 2025-10-06
