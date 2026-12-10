-- Sebastian --

CREATE TABLE IF NOT EXISTS compras_pecas (
    id_compra INT AUTO_INCREMENT PRIMARY KEY,
    id_fornecedor INT NOT NULL,
    data_compra DATE NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (id_fornecedor) REFERENCES fornecedores(id_fornecedor)
);

INSERT INTO compras_pecas (id_fornecedor, data_compra, valor_total) VALUES
(6, '2026-10-01', 5998.00),
(1, '2026-10-05', 4594.85),
(1, '2026-10-10', 960.00),
(4, '2026-10-15', 201.00),
(8, '2026-10-20', 1050.00);
(7, '2026-10-22', 1014.00),
(15, '2026-10-24', 598.00),
(2, '2026-10-27', 1460.00),
(5, '2026-10-29', 2270.00),
(16, '2026-11-03', 1050.00),
(12, '2026-11-05', 1440.00),
(4, '2026-11-07', 1300.00),
(4, '2026-11-10', 840.00),
(10, '2026-11-12', 1740.00),
(14, '2026-11-14', 875.00),
(3, '2026-11-17', 690.00),
(13, '2026-11-19', 665.00),
(11, '2026-11-21', 680.00),
(9, '2026-11-24', 660.00),
(17, '2026-11-26', 340.00);
