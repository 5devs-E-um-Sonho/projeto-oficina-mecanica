-- Sebastian --

CREATE TABLE IF NOT EXISTS itens_compra (
    id_item_compra INT AUTO_INCREMENT PRIMARY KEY,
    id_compra INT NOT NULL,
    id_peca INT NOT NULL,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_compra) REFERENCES compras_pecas(id_compra),
    FOREIGN KEY (id_peca) REFERENCES pecas(id)
);

INSERT INTO itens_compra (id_compra, id_peca, quantidade, valor_unitario) VALUES
(1, 1, 20, 299.90),
(2, 2, 7, 420.70),
(2, 4, 5, 329.99),
(3, 3, 12, 80.00),
(4, 7, 2, 100.50),
(5, 6, 3, 350.00),
(6, 8, 15, 35.00),
(6, 9, 10, 48.90),
(7, 11, 20, 29.90),
(8, 12, 6, 120.00),
(8, 13, 4, 185.00),
(9, 14, 4, 350.00),
(9, 15, 3, 290.00),
(10, 16, 5, 210.00),
(11, 17, 3, 480.00),
(12, 18, 2, 650.00),
(13, 19, 2, 420.00),
(14, 20, 3, 580.00),
(15, 21, 5, 175.00),
(16, 22, 3, 230.00),
(17, 23, 7, 95.00),
(18, 24, 8, 85.00),
(19, 25, 6, 110.00),
(20, 10, 8, 42.50);