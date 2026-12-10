-- Sebastian --

CREATE TABLE IF NOT EXISTS movimentacoes_pecas (
    id_movimentacao INT AUTO_INCREMENT PRIMARY KEY,
    id_peca INT NOT NULL,
    id_uso INT NULL UNIQUE,
    tipo VARCHAR(20) NOT NULL,
    quantidade INT NOT NULL,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    origem VARCHAR(100),
    FOREIGN KEY (id_peca) REFERENCES pecas(id),
    FOREIGN KEY (id_uso) REFERENCES pecas_utilizadas(id)
);

INSERT INTO movimentacoes_pecas (id_peca, tipo, quantidade, data_hora, origem) VALUES
(1, 'ENTRADA', 20, '2026-10-01 09:00:00', 'Compra 1'),
(2, 'ENTRADA', 7, '2026-10-05 09:00:00', 'Compra 2'),
(4, 'ENTRADA', 5, '2026-10-05 09:00:00', 'Compra 2'),
(3, 'ENTRADA', 12, '2026-10-10 09:00:00', 'Compra 3'),
(7, 'ENTRADA', 2, '2026-10-15 09:00:00', 'Compra 4'),
(6, 'ENTRADA', 3, '2026-10-20 09:00:00', 'Compra 5'),
(8, 'ENTRADA', 15, '2026-10-22 09:00:00', 'Compra 6'),
(9, 'ENTRADA', 10, '2026-10-22 09:00:00', 'Compra 6'),
(11, 'ENTRADA', 20, '2026-10-24 09:00:00', 'Compra 7'),
(12, 'ENTRADA', 6, '2026-10-27 09:00:00', 'Compra 8'),
(13, 'ENTRADA', 4, '2026-10-27 09:00:00', 'Compra 8'),
(14, 'ENTRADA', 4, '2026-10-29 09:00:00', 'Compra 9'),
(15, 'ENTRADA', 3, '2026-10-29 09:00:00', 'Compra 9'),
(16, 'ENTRADA', 5, '2026-11-03 09:00:00', 'Compra 10'),
(17, 'ENTRADA', 3, '2026-11-05 09:00:00', 'Compra 11'),
(18, 'ENTRADA', 2, '2026-11-07 09:00:00', 'Compra 12'),
(19, 'ENTRADA', 2, '2026-11-10 09:00:00', 'Compra 13'),
(20, 'ENTRADA', 3, '2026-11-12 09:00:00', 'Compra 14'),
(21, 'ENTRADA', 5, '2026-11-14 09:00:00', 'Compra 15'),
(22, 'ENTRADA', 3, '2026-11-17 09:00:00', 'Compra 16'),
(23, 'ENTRADA', 7, '2026-11-19 09:00:00', 'Compra 17'),
(24, 'ENTRADA', 8, '2026-11-21 09:00:00', 'Compra 18'),
(25, 'ENTRADA', 6, '2026-11-24 09:00:00', 'Compra 19'),
(10, 'ENTRADA', 8, '2026-11-26 09:00:00', 'Compra 20');