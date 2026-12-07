# Como contribuir

## Fluxo

1. Crie uma branch a partir da `main`.
2. Altere `index.html` ou `public/` e rode `node scripts/build.mjs` para sincronizar `dist/` antes de commitar — sem `dist/` atualizado o deploy não reflete a mudança.
3. Commite com o autor `Coach-Montanha <Coach-Montanha@users.noreply.github.com>` (a Vercel bloqueia deploys de outros autores).
4. Abra o PR para a `main` descrevendo o que mudou e como foi testado. **Não mergeie direto na `main`.**

## Regras

- Não commite chaves, tokens ou credenciais — veja [SECURITY.md](SECURITY.md).
- Não mova `DEV_GUIDE.md` para `public/` ou `dist/` (documento interno; exposição via HTTP).
- `index.html` é o app inteiro: mudanças grandes devem ser fatiadas em PRs pequenos e revisáveis.
- Siga as regras do [AGENTS.md](AGENTS.md) e do específico [docs/AGENTS-PROJETO.md](docs/AGENTS-PROJETO.md).
