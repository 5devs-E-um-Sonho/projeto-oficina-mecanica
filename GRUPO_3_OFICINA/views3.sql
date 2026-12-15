CREATE OR REPLACE VIEW
vw_pagamentos_cleintes AS SELECT
pagamentos.id AS id_pagamento, clientes.nome_cliente AS nome_cliente, 
pagamentos.valor AS valor,
pagamentos.pagamento AS status_pagamento
FROM pagamentos 
INNER JOIN clientes
ON clientes.id = pagamentos.id_cliente;