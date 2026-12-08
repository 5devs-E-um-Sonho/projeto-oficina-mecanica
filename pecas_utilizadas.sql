CREATE TABLE pecas_utilizadas(
    id INT AUTO_INCREMENT PRIMARY KEY, 
    id_nome_pecas INT NOT NULL,
    valor DECIMAL (10,2) NOT NULL,
    quantidade INT NOT NULL,
    especificacao TEXT NOT NULL,
    id_garantias INT NOT NULL,
    FOREIGN KEY (id_garantias) REFERENCES garantias(id),
    FOREIGN KEY (id_nome_pecas) REFERENCES pecas(id)
);

INSERT INTO pecas_utilizadas (nome, valor, quantidade, especificacao) VALUES
(1, 299.90, 20, 'novo', 1),
(2, 420.70, 7, 'novo', 2),
(3, 80.00, 12, 'novo', 3),
(4, 329.99, 5, 'novo', 4),
(5, 2345.00, 1, 'retificação completa', 5),
(6, 350.00, 3, 'usado', 6),
(7, 100.50, 2, 'nova e seminova', 7);