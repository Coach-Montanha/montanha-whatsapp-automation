# AGENTS — Montanha WhatsApp Automation (camada específica do projeto)

> Complementa o `AGENTS.md` da raiz, que é o template genérico do Ecossistema Montanha (regras de UI/acessibilidade e armadilhas da Vercel). Este arquivo traz **só o específico deste projeto**. Em caso de conflito, vale o mais restritivo.

## O que é

SaaS multi-tenant de CRM + automação de WhatsApp. SPA estática, zero dependências npm (`package.json` só tem scripts), Tailwind/Lucide via CDN, `index.html` monolítico (~178 KB).

## Comandos

```bash
node scripts/dev.mjs     # dev local, porta 8080 (ou --port / PORT)
node scripts/build.mjs   # build: limpa dist/, copia public/, mescla arquivos da raiz
```

## Regras específicas

- **Sempre rebuildar `dist/` antes de commitar** qualquer mudança em `index.html` ou `public/` — a Vercel publica `dist/` (`vercel.json`: `outputDirectory: "dist"`).
- **Autor de commit obrigatório:** `Coach-Montanha <Coach-Montanha@users.noreply.github.com>` — outro autor bloqueia o deploy na Vercel (time `Ecossistema Montanha`, plano Hobby).
- **Nunca mover `DEV_GUIDE.md` para `public/` ou `dist/`** — documento interno, não pode ser servido via HTTP.
- **Não reescrever o histórico publicado** (este projeto já foi conectado ao Lovable; ver aviso no `AGENTS.md` da raiz).
- **Variáveis de ambiente:** chaves de LLM via `VITE_*_API_KEY` (ver `.env.example`); conexão Supabase **não verificada** no código — não invente nomes de variáveis.
- **Auth:** `public/ecosystem-auth-service.js`; autenticação multi-tenant com PIN de 10 dígitos e códigos legados `MTN-XXXX`; banner de impersonação de suporte embutido no topo do `index.html`.
- **Capacitor:** `capacitor.config.json` existe para build de APK, mas o fluxo de build Android não está documentado/verificado neste repo — não afirme comandos sem confirmar.
