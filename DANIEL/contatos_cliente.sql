--DANIEL
CREATE TABLE IF NOT EXISTS contatos_cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    contato_cliente VARCHAR(100) UNIQUE NOT NULL,
    cliente_id INT NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

INSERT INTO contatos_cliente (contato_cliente, cliente_id)
VALUES ('raquel@gmail.com', 1),
    ('sofia@gmail.com', 2),
    ('pedro@gmail.com', 3),
    ('julia@gmail.com', 4),
    ('josepe@gmail.com', 5),
    ('joao@gmail.com', 6),
    ('eduardo@gmail.com', 7),
    ('kauan@gmail.com', 8),
    ('hemisferiosul@gmail.com', 9),
    ('lucas2@gmail.com', 10);

INSERT INTO contatos_cliente (contato_cliente, cliente_id)
VALUES ('metano@gmail.com', 11),
    ('etano@gmail.com', 12),
    ('propano@gmail.com', 13),
    ('butano@gmail.com', 14),
    ('pentano@gmail.com', 15),
    ('hexano@gmail.com', 16),
    ('heptano@gmail.com', 17),
    ('octano@gmail.com', 18),
    ('hemisferionorte@gmail@gmail.com', 19),
    ('dompedrosegundo@gmail.com', 20);