-- Sebastian --

CREATE TABLE IF NOT EXISTS itens_compra (
    id_item_compra INT AUTO_INCREMENT PRIMARY KEY,
    id_compra INT NOT NULL,
    id_peca INT NOT NULL,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_compra) REFERENCES compras_pecas(id_compra),
    FOREIGN KEY (id_peca) REFERENCES pecas(id_peca)
);

INSERT INTO itens_compra (id_compra, id_peca, quantidade, valor_unitario) VALUES
(1, 1, 20, 299.90),
(2, 2, 7, 420.70),
(2, 4, 5, 329.99),
(3, 3, 12, 80.00),
(4, 7, 2, 100.50),
(5, 6, 3, 350.00);