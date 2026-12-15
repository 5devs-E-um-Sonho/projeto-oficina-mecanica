CREATE VIEW vw_orcamentos_completos AS
SELECT 
    orcamentos.id AS id_orcamentos,
    clientes.nome_cliente AS nome_cliente,
    pecas.nome AS pecas_utilizadas,
    orcamentos.a_pagar AS a_pagar, 
    aprovacoes.status AS status_aprovacao
FROM orcamentos
INNER JOIN clientes
	ON clientes.id = orcamentos.id_cliente
INNER JOIN pecas_utilizadas
	ON pecas_utilizadas.id = orcamentos.id_pecas_utilizadas
INNER JOIN pecas
	ON pecas.id = pecas_utilizadas.id_nome_pecas
INNER JOIN aprovacoes
	ON aprovacoes.id_orcamento = orcamentos.id;


CREATE OR REPLACE VIEW
vw_pagamentos_cleintes AS SELECT
pagamentos.id AS id_pagamento, clientes.nome_cliente AS nome_cliente, 
pagamentos.valor AS valor,
pagamentos.pagamento AS status_pagamento
FROM pagamentos 
INNER JOIN clientes
ON clientes.id = pagamentos.id_cliente;

CREATE OR REPLACE VIEW
vw_pagamentos_cleintes AS SELECT
pagamentos.id AS id_pagamento, clientes.nome_cliente AS nome_cliente, 
pagamentos.valor AS valor,
pagamentos.pagamento AS status_pagamento
FROM pagamentos 
INNER JOIN clientes
ON clientes.id = pagamentos.id_cliente;