CREATE TABLE IF NOT EXISTS historico_status (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_ordem INT NOT NULL,
    id_status INT NOT NULL,
    data_hora DATETIME,
    observacao TEXT,

    FOREIGN KEY (id_ordem) REFERENCES ordens_servico(id_ordem),
    FOREIGN KEY (id_status) REFERENCES status_ordem(id_status)
);
INSERT INTO historico_status
(id_ordem, id_status, data_hora, observacao)
VALUES
(1, 1, '2026-12-01 08:00:00', 'Ordem de servico aberta.'),
(1, 2, '2026-12-01 09:00:00', 'Veiculo em analise.'),
(1, 3, '2026-12-01 15:00:00', 'Servico concluido.'),
(2, 1, '2026-12-02 08:30:00', 'Ordem de servico aberta.'),
(2, 2, '2026-12-02 09:30:00', 'Manutencao iniciada.'),
(3, 1, '2026-12-03 08:00:00', 'Ordem de servico aberta.'),
(3, 2, '2026-12-03 10:00:00', 'Aguardando avaliacao tecnica.'),
(4, 1, '2026-12-04 08:00:00', 'Ordem de servico aberta.'),
(4, 2, '2026-12-04 09:00:00', 'Veiculo em manutencao.'),
(5, 1, '2026-12-05 08:00:00', 'Ordem de servico aberta.'),
(5, 2, '2026-12-05 10:00:00', 'Aguardando execucao do servico.'),
(6, 1, '2026-12-06 08:00:00', 'Ordem de servico aberta.'),
(7, 1, '2026-12-07 08:00:00', 'Ordem de servico aberta.'),
(8, 2, '2026-12-08 09:00:00', 'Servico em andamento.'),
(9, 1, '2026-12-08 10:00:00', 'Ordem de servico aberta.');
