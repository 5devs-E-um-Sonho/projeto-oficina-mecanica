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

--q07 todos os ajudatnes ativos
SELECT * FROM funcionarios WHERE cargo = "ajudante" AND ativo = TRUE;

--q08 veiculos com placa que começa com C e acaba em 0 que sejam dos anos 2001 , 2002 e 2003;
SELECT * FROM veiculos WHERE placa LIKE "C%0" AND ano IN (2001,2002,2003);

--q09 todos os diferentes fabricantes 
SELECT DISTINCT fabricante FROM modelos;

--q10 veiculos pretos ordenados pelo ano de mais novo a mais antigo
SELECT * FROM veiculos WHERE cor = "Preto" ORDER BY ano DESC;

--q11 peças utilizadas com valor acima de 50Rs
SELECT * FROM pecas_utilizadas WHERE valor > 50;

--q12 peças utilizadas novas com valor entre 300 e 2500
SELECT * FROM pecas_utilizadas WHERE valor BETWEEN 300 AND 2500 AND especificacao = "novo";

--q13 todas garantias de entre 3 e 6 meses, e de 6 meses a 1 ano
SELECT * FROM garantias WHERE tempo_garantia IN ("6 meses a 1 ano","3 a 6 meses");

--q14 fornecedores que tem a palavra peças no Nome
SELECT * FROM fornecedores WHERE nome LIKE "%Peças%";

--q15 peças com quantidade menor a 10 (precisam reposiçao)
SELECT * FROM pecas WHERE quantidade < 7 OR descricao = "usado";

--q16 funcionarios com mais serviços concluidos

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

--q07 todos os ajudatnes ativos
SELECT * FROM funcionarios WHERE cargo = "ajudante" AND ativo = TRUE;

--q08 veiculos com placa que começa com C e acaba em 0 que sejam dos anos 2001 , 2002 e 2003;
SELECT * FROM veiculos WHERE placa LIKE "C%0" AND ano IN (2001,2002,2003);

--q09 todos os diferentes fabricantes 
SELECT DISTINCT fabricante FROM modelos;

--q10 veiculos pretos ordenados pelo ano de mais novo a mais antigo
SELECT * FROM veiculos WHERE cor = "Preto" ORDER BY ano DESC;

--q11 peças utilizadas com valor acima de 50Rs
SELECT * FROM pecas_utilizadas WHERE valor > 50;

--q12 peças utilizadas novas com valor entre 300 e 2500
SELECT * FROM pecas_utilizadas WHERE valor BETWEEN 300 AND 2500 AND especificacao = "novo";

--q13 todas garantias de entre 3 e 6 meses, e de 6 meses a 1 ano
SELECT * FROM garantias WHERE tempo_garantia IN ("6 meses a 1 ano","3 a 6 meses");

--q14 fornecedores que tem a palavra peças no Nome
SELECT * FROM fornecedores WHERE nome LIKE "%Peças%";

--q15 peças com quantidade menor a 10 (precisam reposiçao)
SELECT * FROM pecas WHERE quantidade < 7 OR descricao = "usado";

--q16 buscando as aprovaçoes aprovadas
SELECT * FROM aprovacoes WHERE status = "aprovado"; 

--q17 buscando as aprovaçoes reprovadas
SELECT * FROM aprovacoes WHERE status = "reprovado"; 

--q18 buscando as aprovaçoes em andamento
SELECT * FROM aprovacoes WHERE status = "em andamento"; 

--q19 buscando valor medio de pagamento
SELECT AVG(valor) AS valor_medio FROM pagamentos; 

--q20 buscando valor medio de pagamento
SELECT * FROM pecas WHERE nome LIKE "f%";

