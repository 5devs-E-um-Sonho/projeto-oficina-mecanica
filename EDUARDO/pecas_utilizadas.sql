CREATE TABLE pecas_utilizadas(
    id INT AUTO_INCREMENT PRIMARY KEY, 
    id_nome_pecas INT NOT NULL,
    valor DECIMAL (10,2) NOT NULL,
    quantidade INT NOT NULL,
    especificacao TEXT NOT NULL,
    FOREIGN KEY (id_nome_pecas) REFERENCES pecas(id)
);

INSERT INTO pecas_utilizadas (id_nome_pecas, valor, quantidade, especificacao) VALUES
(1, 299.90, 1, 'Kit 4 pneus novos'),
(2, 420.70, 7, 'novo'),
(3, 80.00, 12, 'novo'),
(4, 329.99, 5, 'novo'),
(5, 2345.00, 1, 'retificação completa'),
(6, 350.00, 3, 'usado'),
(7, 100.50, 2, 'nova e seminova'),
(8, 35.00, 1, 'novo'),
(9, 48.90, 1, 'novo'),
(10, 42.50, 1, 'novo'),
(11, 29.90, 1, 'novo'), 
(12, 120.00, 1, 'novo'),
(13, 185.00, 1, 'novo'),
(14, 350.00 , 1, 'novo'),
(15, 290.00, 1, 'novo'),
(16, 210, 1, 'novo'),
(17, 480.00, 1, 'novo'),
(18, 650, 1, 'usado'),
(19, 420.00, 1, 'usado' ),
(20, 580, 1, 'novo');