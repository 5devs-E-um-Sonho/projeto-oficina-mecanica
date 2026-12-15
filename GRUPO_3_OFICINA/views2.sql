CREATE OR REPLACE VIEW vw_estoque_baixo AS
SELECT
    pecas.id AS nome_peca,
    estoque_pecas.quantidade_atual AS quantidade_atual,
    estoque_pecas.estoque_minimo AS estoque_minimo
FROM estoque_pecas
    INNER JOIN pecas on pecas.id = estoque_pecas.id_peca
WHERE estoque_pecas.quantidade_atual <= estoque_pecas.estoque_minimo