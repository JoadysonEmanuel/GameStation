USE gamestation;

-- INVESTIGAÇÃO PARA OS AJUSTES (UPDATES)

-- Análise 1 (PRODUTO): consultar itens para verificar categorias atuais e nomes/preços antes de ajustar
SELECT id_produto, nome, categoria, preco
FROM PRODUTO;

-- Resultado encontrado:
-- 1 | Coca-cola         | LANCHE | 4.50
-- 2 | Coxinha           | LANCHE | 2.50
-- 3 | Pastel            | LANCHE | 2.50
-- 4 | Água              | LANCHE | 2.00
-- 5 | Bolo de chocolate | LANCHE | 5.00

-- Análise 2 (VENDA): consultar vendas sem observação registrada para preencher a nova coluna
SELECT id_venda, observacao
FROM venda
WHERE observacao IS NULL;

-- Resultado encontrado:
-- | id_venda | observacao |
-- | --- | --- |
-- | 1 | NULL |
-- | 2 | NULL |
-- | 3 | NULL |
-- | 4 | NULL |
-- | 5 | NULL |
-- Análise 3 (MANUTENCAO_PC): consultar manuteções para verificar descrições e custos antes de ajustar
SELECT id_manutencao, id_pc, descricao, custo
FROM MANUTENCAO_PC;
-- Resultado encontrado:
-- | id_manutencao | id_pc | descricao | custo |
-- | --- | --- | --- | --- |
-- | 1 | 3 | problema na placa de video, precisou trocar | 5200.00 |
-- | 2 | 1 | preventiva e limpeza | 0.00 |
-- | 3 | 2 | preventiva e limpeza | 0.00 |
-- | 4 | 4 | preventiva e limpeza | 0.00 |
-- | 5 | 5 | preventiva e limpeza | 0.00 |

-- Conferência pós update
SELECT id_produto, nome, categoria FROM PRODUTO;
-- 1	Coca-cola	BEBIDA
-- 2	Coxinha	LANCHE
-- 3	Pastel	LANCHE
-- 4	Água	BEBIDA
-- 5	Bolo de chocolate	SOBREMESA
-- como podemos ver, as alterações foram feitas, agr estão divididos por categoria.

SELECT id_venda, observacao FROM venda;
-- 1	Venda concluída no caixa
-- 2	Entregue durante a sessão, 
-- podemos ver que aqui tbm ocorreu tudo bem sendo registrado as observações.

SELECT id_manutencao, descricao FROM MANUTENCAO_PC;
-- 1	Placa de vídeo defeituosa substituída e testada
-- 2	Manutenção preventiva e limpeza concluída
-- 3	Manutenção preventiva e limpeza concluída
-- 4	preventiva e limpeza
-- 5	preventiva e limpeza
-- como podemos ver, aqui ja msotra que os problemas foram feitos e corrigidos e atualizados.