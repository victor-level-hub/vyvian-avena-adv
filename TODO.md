# TODO — Site Vyvian Avena (vyavenaadv.com)
*Espelho do doc `claude/TODO.md` do projeto claude.ai · atualizado a 24 jul 2026*
*Regra: quem concluir/criar tarefas atualiza AMBOS (este ficheiro e o doc do projeto).*

## Regras de qualidade (aprendidas — aplicar SEMPRE)

- **29 jul 2026 · verificação pós-deploy:** o hash/MD5 do bundle NÃO chega — um `ReferenceError` (ex.: identificador indefinido, que o build não deteta) deixa a Área Privada inteira em branco e o bundle continua «igual ao local». Depois de CADA deploy do admin, verificar a RENDERIZAÇÃO em browser real: Playwright headless (`ignoreHTTPSErrors: true` no container), token falso em `sessionStorage` (`vyvian_admin_token` + `vyvian_admin_user`), abrir `/admin/painel` e exigir `.adm-sidebar` presente e zero `pageerror`. Nota: em `vite preview` local não há API — o Dashboard rebenta ao destruturar a resposta HTML; só a produção valida de verdade. Cache da edge: esperar ~1 min ou testar duas vezes após o deploy.

- **27 jul 2026 · campos de escrita:** nunca deixar um campo de entrada sem cursor (caret) visível e sem foco garantido. Todo o input/textarea tem `caret-color` explícito e, em diálogos modais, o campo força e recupera o foco — o TipTap/ProseMirror rouba o teclado se o deixarem (diálogos emitem `adm-dialog-open/close` e o RichEditor desativa-se enquanto houver diálogo aberto).

- **27 jul 2026 · tooltips:** NUNCA usar o tooltip padrão do browser (atributo `title`) — sempre o tooltip do site (TipLayer em `rs/ui.jsx`): elementos usam `data-tip`, a camada é um portal em `document.body` que herda o tema light/dark do `.rs-scope` de origem e prende a caixa aos limites da janela — um tooltip NUNCA pode sair cortado (cuidado com `overflow` de invólucros).

## Prioridade alta (código)

- [x] **Editor Insights — 5 correções da Dra. + Engajamento (1 ago, `bee4a0a`, em produção):**
  inserir fotos («JSON incompleto» — 8192 tokens + JSON forçado + motor de reserva, mesmo
  remédio da Nota da IA), aviso legal determinístico (código acrescenta na geração e na fila
  de publicação — nunca depende do modelo), título destravado (maxLength=120 silencioso
  engolia o teclado quando o título gerado vinha no limite), **Correções por IA** (cartão na
  sidebar do editor: a Dra. descreve a correção, a IA aplica ao artigo inteiro com verificação
  nas fontes e nota do que ficou por aplicar), **Apagar rascunho** (DELETE + botão no editor e
  na lista Tema Livre; preserva imagens do Banco; publicados não se apagam; tema volta a
  «sugerido»). Aba Engajamento: tooltips nas colunas do ranking, TipLayer com 3.ª passagem
  (nunca corta nas margens), «Atualizado a DD/MM às HH:MM» + botão **Atualizar agora**
  (POST /api/stats/engagement/sync autenticado). Testado localmente ponta-a-ponta e em produção.

- [x] **Redesign v3 em TODA a Área Privada — CONCLUÍDO 5/5** (27–28 jul, `90f36a1` Painel, `107648c` Clientes, `75b12a2` Parcelas+Calendário+Notificações): todos os menus no design system das Redes Sociais via **RsShell** (`rs/ui.jsx`) — shell `.rs-scope` com toggle light/dark persistido ('rs-theme'), primitivas Icon/Ticker/Reveal/Seg/PanelHead, tooltips data-tip (nunca title nativo, nunca cortados), caret visível, seletores `.adm-root .rs-scope` contra o admin.css. Parcelas: KPIs do mês + tabela rs + modal WhatsApp redesenhado. Calendário: CSS gcal-* convertido para variáveis do tema, vistas em Seg, admConfirm no apagar. Notificações: interruptores dourados, destinos .field, histórico e modelos em glass. Lógica e endpoints 100% inalterados. **Aguarda validação visual do Victor nos dois temas.** (Fora do rollout: ClientDetail.jsx e NewClient.jsx — fase posterior, se pedido.)

- [x] **PUBLICAR (fase final do Insights)** — CONCLUÍDO 27 jul e validado em produção: 1.º artigo publicado pelo robô (/blog/urgencia-em-processos-de-nacionalidade-nova-deliberacao). Fila no Worker (PUBLISH_KEY) + GitHub Actions a cada 15 min (md, imagens R2 + webp, narração com timestamps, build com gate SEO, deploy, confirmação).
- [ ] **Aba Site → lista de artigos publicados** (estilo lista de temas livres): data+hora de publicação, acessos até ao momento (site_page_views), resumo curto, link direto, seta para edição, e expansor com log de alterações (nova tabela artigo_log: publicado / imagem alterada / texto alterado de→para).

- [ ] **PDF do plano de pagamento** no formato padrão da Dra. Vyvian, com envio automático ao cliente (área privada).
- [x] **Filtro na lista de clientes** (área privada) — CONCLUÍDO, já em produção (verificado 31 jul 2026: strings do componente confirmadas no chunk `AdminApp-*.js` servido por vyavenaadv.com). Pesquisa por nome/NIF/CPF/email + filtro de área + país (PT/BR) + situação de pagamento (atraso/a vencer/quitado/ofício/pro bono), tudo sincronizado no URL. Implementado em `77d1782` (filtros base) e `107648c` (redesign v3). Este item ficou desatualizado no TODO — o trabalho já existia antes de ser pedido de novo.

## Desenvolvimento — próximos

- [ ] **Títulos do blogue >60 caracteres** — aplicar os 4 títulos novos depois da aprovação da Dra.

## Ações do Victor / da Dra. (não é código)

- [x] Victor: `git pull` em `C:\Users\victor.sousa\Projetos\vyvian-avena-adv` para trazer `134dd49`…`75b12a2` (Insights v4, pipeline PUBLICAR e redesign v3 completo da Área Privada).
- [x] `IG_SYNC_KEY` reposta a 1 ago (rodada nova, guardada no SEGREDOS.md) e usada para semear a aba Engajamento: migração 0027 aplicada ao D1 remoto (a aba dava «Internal server error» sem ela), diário de migrações sincronizado (0019–0027 marcadas como aplicadas — tinham entrado por `d1 execute` sem registo) e 30 dias de histórico recolhidos.
- [ ] Dra.: experimentar as abas **Insights** e **Instagram** e dar feedback.
- [ ] Victor: **créditos Recraft quase no fim (~40)** — fallback de imagem; recarregar se quiser manter o plano B.
- [ ] Dra.: aprovar os 4 títulos novos do blogue.
- [ ] Registos em diretórios (OA → Consulto → Lawzana → Jusbrasil → EscolherAdvogado), 1–2 por semana.

## Concluídas recentemente

- 30 ago 2026 — **Deploys pendentes do celular resolvidos** (branch `claude/deploys-pendentes-mobile-t07y11`):
  a produção e o repo tinham divergido em DUAS frentes. (1) O deploy direto de 12 ago (wrangler, do PC,
  sem sync) tinha posto em produção o **público dos temas do Insights** (campos `alcance`/`publico_alvo`,
  prompt com 50% de peso no tamanho do público, teto de 60 para nicho, chip + «Quem é afetado» nos cartões)
  e o **tema dark global do admin** (`html[data-adm-theme]`: scrollbars dourados e color-scheme) — nada disso
  estava no repo, e o próximo deploy do `publicar.yml` iria REVERTER tudo. (2) O repo tinha a coluna Prazo e
  o botão Editar do Apoio (`c6b11ef`) nunca deployados. Feito: worker de produção recuperado pela API do
  Cloudflare (arquivado em `recuperacao/2026-08-30-worker/`), mudanças reconstruídas no fonte com conferência
  byte a byte do bundle, migração `0035_topics_alcance.sql` (registada como aplicada — colunas já existiam no
  D1), união das duas frentes **deployada e verificada** (browser real: `.adm-sidebar` OK, zero pageerror;
  `/api/*` a responder 401 JSON). *Regra reforçada: depois de um deploy direto, sincronizar o repo NO PRÓPRIO DIA.*

- 28 jul 2026 — **Redesign v3 da Área Privada completo (5/5)** (`90f36a1`, `107648c`, `75b12a2`): Painel, Clientes, Parcelas, Calendário e Notificações no design system das Redes Sociais, com tema claro/escuro partilhado (RsShell), tooltips do site em todo o lado e lógica/endpoints intactos. 1.º artigo do robô confirmado no ar após o deploy (regra do sync de conteúdo publicado aplicada).
- 27 jul 2026 — **Sessão Insights completa (v4)** (`134dd49`…`f00b22f`): redesign «Vyvian Avena Design System v3» das Redes Sociais (dark/light); filtros 60/90/120 dias + agrupamento dia/semana/mês com eixos em todos os gráficos; lightbox/carrossel das capas; marca de água automática (favicon gold/verde) em todas as imagens geradas; campo «Correções de imagem» (regras permanentes no prompt); TEMA LIVRE; fotos no corpo posicionadas pela IA; **Banco de Imagens** (vista IMAGENS, salvar no lightbox, «Usar imagem do banco» sem duplicados, remoção apaga do R2 quando sem uso, selos «NO ARTIGO X»); descartar opção individual; **Banco de Palavras SEO** (keyword_bank alimentado/consumido pela IA, visitas por página via beacon com pathname, métricas no cron); tooltips do site (TipLayer, nunca cortados); prompts com parágrafos curtos/negrito comedido/público PT+BR/termos de pesquisa/coerência de tratamento/alts com keywords; toolbar sticky; **Nota da IA** (0-10 texto+SEO com motivo e melhorias, pós-Guardar); pré-visualização = página real do blogue (navbar/rodapé/prosa/CTA/Continuar a ler, sempre clara) com player «Ouvir este artigo»; **Narração ElevenLabs** no editor (voz Claudia, player dourado 1/1.25/1.5/2x); «Revisto pela Dra.» funcional (data/hora, desmarca se o texto mudar); título/descrição auto-crescem; **PUBLICAR**: fila no Worker (PUBLISH_KEY) + GitHub Actions a cada 15 min (md no formato do blogue, imagens do R2, narração com timestamps/leitura acompanhada, build com gate SEO, deploy, confirmação). Segredos: ELEVENLABS_API_KEY e PUBLISH_KEY no Worker; CLOUDFLARE_API_TOKEN/ELEVENLABS_API_KEY/PUBLISH_KEY no GitHub Actions. Migrações 0019-0024.

- 27 jul 2026 — **Player de narração na pré-visualização**: com narração gerada, a pré-visualização mostra o cartão «Ouvir este artigo» idêntico ao do blogue (play dourado, progresso clicável, 1/1.25/1.5x), no topo da prosa; leitura acompanhada palavra a palavra continua a nascer na publicação.
- 27 jul 2026 — **«Revisto pela Dra.» funcional** (`9bb8c9f`): a caixa da checklist de publicação é clicável — marca a revisão final com data/hora (revisto_em, migração 0023), muda o estado para «Aprovado pela Dra. — pronto a publicar», e desmarca sozinha se o conteúdo mudar depois (guardar título/descrição/corpo diferente ou inserir fotos).
- 27 jul 2026 — **Narração ElevenLabs no editor**: cartão na sidebar gera a narração do artigo finalizado com a voz do blogue (Claudia pt-PT, turbo v2.5), MP3 no R2 com player autenticado, data da geração e aviso se o texto mudar; requer segredo ELEVENLABS_API_KEY no Worker (Victor: `npx wrangler secret put ELEVENLABS_API_KEY < ficheiro.txt` e apagar o ficheiro).
- 27 jul 2026 — **Editor do artigo: 4 melhorias pedidas pela Dra.** (`d5e2ff8`): prompt de geração (Sugestões e Tema Livre) com parágrafos curtos de 1-3 frases e negrito comedido + regra de comprimento (900-1400 palavras: acima sumariza, abaixo detalha); toolbar de formatação segue o scroll (fix do overflow:hidden que quebrava o sticky); «Nota da IA» — após Guardar, nota 0-10 ao texto e à descrição SEO com motivo e melhorias (cartão com barras na sidebar, migração 0021); pré-visualização sempre no layout CLARO do blogue público (mesmo em dark).
- 27 jul 2026 — **Banco de Palavras (SEO)** (`93f3da7`): tabela `keyword_bank` com termo/score/usos/visitas/engajamento IG e data de atualização; a IA alimenta o banco ao gerar artigos e consulta-o na pesquisa de temas (prioriza termos por cobrir) e na escrita (palavra-chave principal no título/descrição/1.º parágrafo/H2, público PT+BR); métricas recalculadas no cron diário; beacon /api/hit passa a enviar o pathname → `site_page_views` (visitas por página); guarda de foco no campo «Correções de imagem».
- 27 jul 2026 — **Banco de Imagens v3** (`be2d716`): sem duplicados — «Usar imagem do banco» recusa imagens que já estão nas opções do artigo (origem na ronda atual ou cópia existente) e o modal esmaece-as com o selo «NO ARTIGO»; blockquote do editor legível no tema dark (`8368f11`).
- 27 jul 2026 — **Banco de Imagens v2** (`082cf63`): remover do banco apaga o ficheiro do R2 quando a imagem já não está em uso em nenhum artigo (capa/corpo/opções atuais — senão mantém-se e o toast explica); botão «Usar imagem do banco» no editor abre modal com as guardadas, seleção múltipla e «Adicionar N no artigo» (cópia R2 com chave determinística — sem duplicados na ronda).
- 27 jul 2026 — **Banco de Imagens** (`0fb59e9`): nova vista «IMAGENS» na pílula do Insights com as imagens guardadas pela Dra. (data, artigo de origem, ampliação, remoção); botão «Salvar imagens» na sidebar do editor (abaixo de «Ver ampliadas», usa a seleção «+») e «Salvar imagem» no lightbox; duplicados detetados pelo ID («Imagem salva com sucesso.» / «Esta imagem já foi salva no dia X.»); tabela D1 `image_bank` (migração 0019) e endpoints `/api/insights/banco`.
- 27 jul 2026 — **Tema livre, fotos no corpo do artigo e fix definitivo do cursor** (`196e512`, `500b413`): vista «TEMA LIVRE» (a Dra. escreve o assunto → artigo no editor; lista de anteriores), fotos marcadas com «+» inseridas pela IA após o parágrafo mais relacionado (TipTap com Image; imagens públicas em GET), e caret dourado + editor desativado durante diálogos (causa-raiz do campo «não editável»).
- 25 jul 2026 — **Insights: campo «Correções de imagem»**: a Dra. aponta erros grotescos das imagens (ex.: ecrã do telemóvel ao contrário) na sidebar do editor ou no botão «Reportar erro» do lightbox; cada nota vira regra permanente injetada no prompt de todas as gerações seguintes (KV, endpoints /api/insights/image-rules). Primeira regra registada: ecrã do telemóvel virado para quem o segura.
- 25 jul 2026 — **Insights: lightbox das capas + marca de água com o favicon** (`da9dc7b`): ampliação a ecrã inteiro com setas/teclado/swipe, miniaturas e «Usar como capa»; marca de água no padrão do blogue (logo-coluna, canto inferior direito, dourado/verde conforme o canto) composta no browser e gravada no R2 via novo `PUT /api/insights/images/:id` — aplicada automaticamente a cada geração e retroativamente às 4 imagens do artigo de teste. Prompt de imagem corrigido: ecrãs de telemóvel virados para quem os usa.
- 25 jul 2026 — **Filtros de período e agrupamento nas Redes Sociais** (`eb0634a`): períodos 1/7/15/30/60/90/120 dias, «Agrupar por» dias · semanas · meses (soma p/ visitas e curtidas, último valor p/ seguidores, diferença p/ novos), legenda do filtro em chip, rótulos do eixo Y nas linhas-guia e legenda «Eixo X / Eixo Y» em todos os gráficos e sparklines das abas Instagram e Site.
- 25 jul 2026 — **Redesign visual do menu Redes Sociais** em produção (`ee52dca`), a partir do pack «Vyvian Avena Design System v3» do Claude Design: secção escura por defeito com modo claro, fundo vivo (auroras + spotlight), abas tubelight, bento com KPIs animados, gráficos novos, grelha Instagram com tilt/focus, cartões de tema com score em gradiente, StepLoader narrado nos 3 fluxos lentos + confetti, Fontes com AI-input e barras de nível, editor e pré-visualização re-skinnados (contraste AA por construção). Endpoints e fluxos inalterados.
- 24 jul 2026 — **Redes Sociais: teste ponta-a-ponta autenticado** das duas abas novas, em produção. Instagram (KPIs, gráfico, grelha) e Insights (Atualizar → 10 temas com fontes cruzadas → gerar artigo → 4 imagens → capa → pré-visualizar → Fontes com adição por link) verificados. Dois defeitos encontrados e corrigidos (`79500da`): tags `<cite>` da pesquisa web a passarem para o artigo (itálico na pré-visualização) e contraste do título do herói na pré-visualização.
- 24 jul 2026 — **Estatísticas Fase B — Instagram** em produção: aba Instagram real (seguidores, novos no período, publicações, curtidas recentes, gráfico de evolução, últimas 12 publicações com miniaturas). Token de longa duração no KV com auto-renovação, sync no cron diário, miniaturas no R2, migração `0018_instagram.sql`.
- 24 jul 2026 — **Aba Insights nas Redes Sociais** em produção (temas IA + fontes cruzadas, artigos com editor rico, 4 imagens Gemini→R2, pré-visualização, secção Fontes). Menu renomeado "Redes Sociais". GitHub posto em dia.
- 23 jul 2026 — Estatísticas Fase A (acessos ao site).
