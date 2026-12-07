# Política de segurança

## Reportar uma vulnerabilidade

Não abra uma issue pública com os detalhes. Abra um **GitHub Security Advisory** neste repositório (aba Security) ou contate o mantenedor (@Coach-Montanha) descrevendo o problema, o impacto e, se possível, como reproduzir.

## Regras

- Nunca commite chaves de API, tokens, senhas ou credenciais — use `.env` (veja `.env.example`) e nunca suba o `.env`.
- O app roda multi-tenant com isolamento por RLS no Supabase: mudanças no `supabase_schema.sql` ou nas políticas de acesso exigem revisão.
- O modo de impersonação (suporte técnico) só pode ser usado por contas autorizadas; não amplie seu alcance sem revisão.
