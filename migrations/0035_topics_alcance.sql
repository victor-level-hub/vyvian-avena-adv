-- Tamanho do público dos temas do Insights (recuperação do deploy direto de
-- 12 ago 2026, feito do celular sem sync do repo — ver PR desta migração).
-- ⚠️ Em PRODUÇÃO estas colunas JÁ EXISTEM (criadas à mão nesse deploy):
-- registar esta migração como aplicada sem a correr, como nas 0019–0027.
ALTER TABLE insight_topics ADD COLUMN alcance TEXT;       -- amplo | medio | restrito
ALTER TABLE insight_topics ADD COLUMN publico_alvo TEXT;  -- quem é afetado (frase curta)
