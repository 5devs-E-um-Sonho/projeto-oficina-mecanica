--q01 clientes que o nome começa com P
SELECT * FROM clientes WHERE nome_cliente LIKE "P%";

--q02 cleintes registrados com id entre 5 e 15
SELECT * FROM clientes WHERE id BETWEEN 5 AND 15;

--q03 peças compradas com valor menor a 2000Rs com ordem decrescente
SELECT * FROM compras_pecas WHERE valor_total < 2000 ORDER BY valor_total DESC;

--q04 puxa o email do cliente 21 registrado
SELECT * FROM contatos_cliente WHERE cliente_id = 21;

--q05 todos os mecanicos gerais da ofinica ativos
SELECT * FROM funcionarios WHERE especialidade_id = 1 AND ativo = TRUE;

--q06 todos os funcionarios nao ativos
SELECT * FROM funcionarios WHERE ativo = FALSE;

--q07 vtodos os ajudatnes
SELECT 