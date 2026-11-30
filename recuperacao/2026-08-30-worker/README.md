# Recuperação — worker de produção (deploy direto de 12 ago 2026)

A 12 ago 2026 (13:48 UTC) foi feito um deploy direto via wrangler do PC do Victor,
a partir de sessões do celular, sem sincronizar o repositório. A produção ficou
à frente do repo com o **público dos temas do Insights** (`alcance`/`publico_alvo`,
teto de 60 para nicho) e o **tema dark global do admin** (`html[data-adm-theme]`),
e ao mesmo tempo o repo ficou à frente da produção com a coluna Prazo e o botão
Editar do Apoio (`c6b11ef`), nunca deployados.

- `worker-producao-12ago.js` — bundle do worker que estava em produção
  (descarregado pela API do Cloudflare via GitHub Actions a 30 ago).
- `deployments.json` / `versions.json` — histórico de deployments do worker.

A 30 ago 2026 as mudanças foram reconstruídas no código-fonte (commit «Sync do
deploy direto de 12 ago») e a união das duas frentes foi deployada; o bundle
local foi conferido byte a byte contra a produção (CSS idêntico; JS apenas com
renomes do minifier). Migração das colunas: `migrations/0035_topics_alcance.sql`,
registada como aplicada no D1 remoto (as colunas já existiam).
