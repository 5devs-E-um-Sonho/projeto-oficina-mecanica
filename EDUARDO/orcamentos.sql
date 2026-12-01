CREATE TABLE orcamentos(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_nome_cliente INT NOT NULL,
    id_veiculos INT NOT NULL,
    id_pecas_utilizadas INT,
    a_pagar DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_nome_cliente) REFERENCES clientes(id),
    FOREIGN KEY (id_veiculos) REFERENCES veiculos(id),
    FOREIGN KEY (id_pecas_utilizadas) REFERENCES pecas_utilizadas(id)
);


INSERT INTO orcamentos (id_nome_cliente, id_veiculos, id_pecas_utilizadas, a_pagar) VALUES 
(7, 2, 1, 299.90),
(1, 2, 2, 420.70),
(5, 5, 5, 2345.00),
(4, 7, 4, 329.99),
(6, 2, 6, 350.00),
(2, 5, 7, 100.50),
(1, 3, 6, 350.00),
(3, 4, 3, 80.00),
(1, 1, 1, 299.90);