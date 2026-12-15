CREATE TABLE orcamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_veiculos INT NOT NULL,
    id_servicos INT NOT NULL,
    id_pecas_utilizadas INT NOT NULL,
    a_pagar DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id),
    FOREIGN KEY (id_veiculos) REFERENCES veiculos(id),
    FOREIGN KEY (id_servicos) REFERENCES servicos(id),
    FOREIGN KEY (id_pecas_utilizadas) REFERENCES pecas_utilizadas(id)
);

   
INSERT INTO orcamentos (id_cliente, id_veiculos, id_servicos, id_pecas_utilizadas, a_pagar) 
    VALUES 
    (21, 1, 4, 1, 299.00),
    (20, 2, 21, 2, 420.70),
    (19, 3, 10, 3, 80.00),
    (18, 4, 20, 4, 329.99),
    (17, 5, 16, 5, 2345.00),
    (14, 8, 1, 8, 35.00),
    (13, 9, 14, 9, 48.90),
    (12, 10, 18, 10, 42.50),
    (16, 6, 15, 6, 350.00),
    (10, 12, 5, 12, 120.70),
    (9, 13, 5, 13, 80.00),
    (8, 14, 8, 14, 329.99),
    (15, 7, 19, 7, 100.50),
    (11, 11, 12, 11, 29.90),
    (7, 15, 8, 15, 2345.00),
    (6 , 16, 10, 16, 350.00),
    (5, 17, 6, 17, 100.50),
    (4, 18, 13, 18, 35.00),
    (3, 19, 16 ,19, 420.90),
    (2, 20, 16,20, 580.00),
    (1, 7, 15, 6, 350.00);