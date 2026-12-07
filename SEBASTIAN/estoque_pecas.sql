-- Sebastian --

CREATE TABLE IF NOT EXISTS estoque_pecas (
    id_estoque INT AUTO_INCREMENT PRIMARY KEY,
    id_peca INT NOT NULL UNIQUE,
    quantidade_atual INT NOT NULL DEFAULT 0,
    estoque_minimo INT NOT NULL DEFAULT 0,
    FOREIGN KEY (id_peca) REFERENCES pecas(id_peca)
);

INSERT INTO estoque_pecas (id_peca, quantidade_atual, estoque_minimo) VALUES
(1, 20, 8),
(2, 7, 2),
(3, 12, 4),
(4, 5, 2),
(6, 3, 1),
(7, 2, 2);