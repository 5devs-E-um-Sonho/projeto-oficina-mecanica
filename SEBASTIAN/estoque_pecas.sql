-- Sebastian --

CREATE TABLE IF NOT EXISTS estoque_pecas (
    id_estoque INT AUTO_INCREMENT PRIMARY KEY,
    id_peca INT NOT NULL UNIQUE,
    quantidade_atual INT NOT NULL DEFAULT 0,
    estoque_minimo INT NOT NULL DEFAULT 0,
    FOREIGN KEY (id_peca) REFERENCES pecas(id)
);

INSERT INTO estoque_pecas (id_peca, quantidade_atual, estoque_minimo) VALUES
(1, 20, 8),
(2, 7, 2),
(3, 12, 4),
(4, 5, 2),
(6, 3, 1),
(7, 2, 2),
(8, 15, 5),
(9, 10, 4),
(10, 8, 3),
(11, 20, 8),
(12, 6, 3),
(13, 4, 6),
(14, 4, 2),
(15, 3, 2),
(16, 5, 2),
(17, 3, 4),
(18, 2, 3),
(19, 2, 3),
(20, 3, 1),
(21, 5, 2),
(22, 3, 1),
(23, 7, 3),
(24, 8, 3),
(25, 6, 2);