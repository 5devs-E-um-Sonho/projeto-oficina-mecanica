CREATE TABLE orcamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_veiculos INT NOT NULL,
    id_pecas_utilizadas INT,
    a_pagar DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id),
    FOREIGN KEY (id_veiculos) REFERENCES veiculos(id),
    FOREIGN KEY (id_pecas_utilizadas) REFERENCES pecas_utilizadas(id)
);

   
INSERT INTO orcamentos (id_cliente, id_veiculos, id_pecas_utilizadas, a_pagar) 
    VALUES 
    (21, 1, 1, 299.00),
    (20, 2, 2, 420.70),
    (19, 3, 3, 80.00),
    (18, 4, 4, 329.99),
    (17, 5, 5, 2345.00),
    (14, 8, 8, 35.00),
    (13, 9, 9, 48.90),
    (12, 10, 10, 42.50),
    (16, 6, 6, 350.00),
    (10, 12, 12, 120.70),
    (9, 13, 13, 80.00),
    (8, 14, 14, 329.99),
    (15, 7, 7, 100.50),
    (11, 11, 11, 29.90),
    (7, 15, 15, 2345.00),
    (6 , 16, 16, 350.00),
    (5, 17, 17, 100.50),
    (4, 18, 18, 35.00),
    (3, 19, 19, 420.90),
    (2, 20, 20, 580.00),
    (1, 7, 6, 350.00);