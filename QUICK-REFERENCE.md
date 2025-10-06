# ⚡ Referência Rápida - Setup Replit

## 🤖 Para o Agente IA

### Primeira Importação do GitHub:

```bash
# 1. Instalar dependências
npm install

# 2. Pedir credenciais (usar ask_secrets tool)
# - JWT_SECRET
# - REACT_APP_SUPABASE_URL
# - REACT_APP_SUPABASE_ANON_KEY
# - DATABASE_URL

# 3. Configurar tabelas workspace do Supabase
node setup-replit-import.mjs

# 4. Reiniciar workflow
# Usar tool: restart_workflow("Dev Server")

# 5. Verificar
# Screenshot de /workspace
```

---

## 👤 Para Humanos

### Setup Completo (30 segundos):

1. **Configure Secrets no Replit (🔒):**
   - `JWT_SECRET`
   - `REACT_APP_SUPABASE_URL`
   - `REACT_APP_SUPABASE_ANON_KEY`
   - `DATABASE_URL`

2. **Execute:**
   ```bash
   npm install
   node setup-replit-import.mjs
   npm run dev
   ```

3. **Acesse:** http://localhost:5000/workspace

---

## 🆘 Problemas?

### Erro PGRST205
```bash
node setup-replit-import.mjs
# Aguarde 10 segundos
# Reinicie o servidor
```

### Workspace vazio
```bash
node setup-replit-import.mjs
```

### Credenciais faltando
- Configure os Secrets no painel do Replit (🔒)
- Execute o script novamente

---

## 📚 Documentação Completa

- **replit.md** - Instruções detalhadas (LEIA PRIMEIRO)
- **AGENTE-LEIA-ISTO.md** - Guia específico para IA
- **SETUP_SUPABASE.md** - Guia de setup do Supabase
- **README.md** - Apresentação do projeto

---

**Login padrão:**
- Email: admin@empresa.com
- Senha: 123456
