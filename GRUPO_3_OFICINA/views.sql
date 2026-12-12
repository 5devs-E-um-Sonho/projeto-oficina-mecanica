CREATE VIEW ordens_abertas AS
SELECT 
    ordens_servico.id, 
    clientes.nome_cliente, 
    veiculos.placa,
    status_ordem.estado
FROM ordens_servico
JOIN veiculos ON ordens_servico.veiculo_id = veiculos.id
JOIN clientes ON veiculos.cliente_id = clientes.id
JOIN status_ordem ON ordens_servico.status_id = status_ordem.id
WHERE status_ordem.estado = 'Aberta';
