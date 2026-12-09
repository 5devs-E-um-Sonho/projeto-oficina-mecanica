CREATE TABLE IF NOT EXISTS diagnosticos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_ordem INT NOT NULL,
    descricao TEXT,
    data_diagnostico DATE,

    FOREIGN KEY (id_ordem) REFERENCES ordens_servico(id_ordem)
);
INSERT INTO diagnosticos
(id_ordem, descricao, data_diagnostico)
VALUES
(1, 'Motor apresentando falhas durante a aceleracao.', '2026-12-01'),
(1, 'Necessidade de troca de oleo do motor.', '2026-12-01'),
(2, 'Desgaste identificado nas pastilhas de freio.', '2026-12-02'),
(2, 'Rodas apresentando desalinhamento.', '2026-12-02'),
(3, 'Bateria apresentando baixa carga.', '2026-12-03'),
(3, 'Falha no sistema de iluminacao.', '2026-12-03'),
(4, 'Amortecedores apresentando desgaste.', '2026-12-04'),
(4, 'Suspensao apresentando ruidos.', '2026-12-04'),
(5, 'Correia do motor necessita substituicao.', '2026-12-05'),
(5, 'Sistema de arrefecimento necessita revisao.', '2026-12-05'),
(6, 'Velas de ignicao apresentando desgaste.', '2026-12-06'),
(6, 'Filtro de ar necessita substituicao.', '2026-12-06'),
(7, 'Falha identificada no sistema eletronico.', '2026-12-07'),
(8, 'Sistema de freios necessita manutencao.', '2026-12-08'),
(9, 'Vazamento identificado no sistema de oleo.', '2026-12-08');


