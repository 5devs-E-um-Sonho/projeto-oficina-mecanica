CREATE TABLE IF NOT EXISTS itens_servico_ordem (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_ordem INT NOT NULL,
    id_servico INT NOT NULL,
    id_funcionario INT NOT NULL,
    tempo DECIMAL(6,2),
    valor_cobrado DECIMAL(10,2),

    FOREIGN KEY (id_ordem) REFERENCES ordens_servico(id_ordem),
    FOREIGN KEY (id_servico) REFERENCES servicos(id_servico),
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario)
);
INSERT INTO itens_servico_ordem
(id_ordem, id_servico, id_funcionario, tempo, valor_cobrado)
VALUES
(1, 1, 1, 0.50, 120.00),
(1, 2, 2, 0.75, 90.00),
(2, 3, 3, 0.50, 70.00),
(2, 4, 4, 1.00, 180.00),
(3, 5, 5, 1.00, 150.00),
(3, 6, 6, 0.50, 80.00),
(4, 7, 7, 1.00, 160.00),
(4, 8, 8, 2.00, 250.00),
(5, 9, 9, 1.50, 190.00),
(5, 10, 10, 2.00, 280.00),
(6, 11, 11, 1.00, 130.00),
(7, 12, 12, 0.75, 110.00),
(7, 13, 13, 0.67, 100.00),
(8, 14, 14, 0.33, 65.00),
(9, 15, 15, 1.00, 140.00);
