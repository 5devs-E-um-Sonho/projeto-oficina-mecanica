-- Sebastian --

CREATE TABLE IF NOT EXISTS movimentacoes_pecas (
    id_movimentacao INT AUTO_INCREMENT PRIMARY KEY,
    id_peca INT NOT NULL,
    id_uso INT NULL UNIQUE,
    tipo VARCHAR(20) NOT NULL,
    quantidade INT NOT NULL,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    origem VARCHAR(100),
    FOREIGN KEY (id_peca) REFERENCES pecas(id_peca),
    FOREIGN KEY (id_uso) REFERENCES pecas_utilizadas(id)
);

INSERT INTO movimentacoes_pecas (id_peca, id_uso, tipo, quantidade, data_hora, origem) VALUES
(1, NULL, 'ENTRADA', 20, '2026-10-01 09:00:00', 'Compra 1'),
(2, NULL, 'ENTRADA', 7, '2026-10-05 09:00:00', 'Compra 2'),
(4, NULL, 'ENTRADA', 5, '2026-10-05 09:00:00', 'Compra 2'),
(3, NULL, 'ENTRADA', 12, '2026-10-10 09:00:00', 'Compra 3'),
(7, NULL, 'ENTRADA', 2, '2026-10-15 09:00:00', 'Compra 4'),
(6, NULL, 'ENTRADA', 3, '2026-10-20 09:00:00', 'Compra 5');