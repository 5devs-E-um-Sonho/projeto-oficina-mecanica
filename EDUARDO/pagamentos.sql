CREATE TABLE pagamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    valor DECIMAL (10,2) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id),
    pagamento ENUM ("Pago", "Aguardando", "Cancelado")
);

INSERT INTO pagamentos (id_cliente, valor, pagamento) VALUES 
(21, 299.00, 'Pago'),
(20, 80.00, 'Aguardando'),
(19, 2345.00, 'Pago'),
(18, 35.00, 'Cancelado'),
(17, 48.90, 'Cancelado'),
(16, 42.50, 'Pago'),
(15, 350.00, 'Pago'),
(14, 120.70, 'Cancelado'),
(13, 80.00, 'Aguardando'),
(12, 329.99, 'Aguardando'),
(11, 80.00, 'Cancelado'),
(10, 329.99, 'Pago'),
(9, 100.50, 'Aguardando'),
(8, 29.90 , 'Pago'),
(7, 2345.00, 'Pago'),
(6, 350.00, 'Aguardando'),
(5, 100.50, 'Cancelado'),
(4, 35.00, 'Cancelado'),
(3, 420.90, 'Pago'),
(2, 580.00, 'Aguardando'),
(1, 350.00, 'Pago');