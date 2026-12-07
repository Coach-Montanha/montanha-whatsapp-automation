# Montanha WhatsApp Automation

SaaS multi-tenant de CRM conversacional e automação de WhatsApp do Ecossistema Montanha: gestão de contatos (importação CSV/Excel e cadastro manual), disparos e agendamento de mensagens com anexos, QR Code de conexão de WhatsApp por usuário/tenant, régua de cobrança e atendimento integrado, com autenticação multi-tenant (Supabase Auth + RLS) e modo de impersonação para suporte técnico.

- **Produção:** https://montanha-whatsapp-automation.vercel.app
- **Guia técnico completo:** [DEV_GUIDE.md](DEV_GUIDE.md) — arquitetura, regras críticas de build/deploy e troubleshooting.
- **Regras específicas deste projeto para agentes:** [docs/AGENTS-PROJETO.md](docs/AGENTS-PROJETO.md) (complementa o [AGENTS.md](AGENTS.md) genérico do ecossistema).

## Stack

SPA estática (HTML5 + Tailwind via CDN + Lucide via CDN), sem dependências npm — o `package.json` só tem scripts. Build em Node.js (`scripts/build.mjs`) gerando `dist/`, deploy na Vercel (`vercel.json`, `outputDirectory: "dist"`). PWA (`manifest.json`, `service-worker.js`) e empacotamento Android via Capacitor (`capacitor.config.json`). Banco e autenticação: Supabase (`supabase_schema.sql`).

## Desenvolvimento local

```bash
node scripts/dev.mjs            # servidor local de desenvolvimento (porta 8080 por padrão; --port ou PORT para trocar)
node scripts/build.mjs          # build estático: limpa dist/, copia public/ e mescla os arquivos da raiz
# ou
npm run dev                     # = node scripts/dev.mjs
npm run build                   # = node scripts/build.mjs
```

Pré-requisito: Node.js. Não há `npm install` com dependências — o app é CDN-based.

## Variáveis de ambiente

Copie `.env.example` para `.env` e preencha as chaves. Variáveis confirmadas no código (`ecosystem-llm-router.js`, `scripts/dev.mjs`):

| Variável | Uso |
|---|---|
| `VITE_GEMINI_API_KEY` | Provedor de IA (fallback padrão do roteador de LLM) |
| `VITE_GROQ_API_KEY` | Provedor de IA |
| `VITE_CEREBRAS_API_KEY` | Provedor de IA |
| `VITE_SAMBANOVA_API_KEY` | Provedor de IA |
| `VITE_OPENROUTER_API_KEY` | Provedor de IA |
| `PORT` | Porta do servidor local de dev (padrão 8080) |

**Supabase — não verificado:** o repositório traz o `supabase_schema.sql` (a aplicar no Editor SQL do Supabase), mas nenhuma variável `VITE_SUPABASE_*` foi encontrada no código. Não invente nomes de variáveis — confirme onde a conexão Supabase é configurada antes de documentar.

## Build e deploy

1. Altere `index.html` ou arquivos em `public/`.
2. Rode `node scripts/build.mjs` para sincronizar `dist/` **antes** de commitar — a Vercel publica `dist/`.
3. Commite com o autor `Coach-Montanha <Coach-Montanha@users.noreply.github.com>`: a Vercel (time `Ecossistema Montanha`, plano Hobby) bloqueia deploys de outros autores.
4. Deploy automático na Vercel a cada push na `main` (ver `vercel.json`: `buildCommand: npm run build`).

Detalhes e troubleshooting em [DEV_GUIDE.md](DEV_GUIDE.md).

## Estrutura

```
├── index.html               # app inteiro (monolito HTML/JS)
├── public/                  # estáticos fonte (ecosystem-auth-service.js, robots.txt, sitemap.xml, icons/)
├── scripts/                 # dev.mjs (servidor local) e build.mjs (build estático para dist/)
├── dist/                    # gerado pelo build — é o que a Vercel publica
├── supabase_schema.sql      # schema do CRM (profiles, contacts, templates, schedules) + RLS
├── capacitor.config.json    # empacotamento mobile
└── vercel.json              # roteamento e headers de segurança
```

## Licença

[MIT](LICENSE)
