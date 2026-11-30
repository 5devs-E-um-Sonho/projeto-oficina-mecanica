--DANIEL--
CREATE TABLE IF NOT EXISTS contatos_cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    contato_cliente VARCHAR(100) UNIQUE NOT NULL,
);

INSERT INTO clientes (email, cliente_id)
VALUES ('raquel@gmail.com'),
    ('sofia@gmail.com'),
    ('pedro@gmail.com'),
    ('julia@gmail.com'),
    ('josepe@gmail.com'),
    ('joao@gmail.com'),
    ('eduardo@gmail.com'),
    ('kauan@gmail.com'),
    ('hemisferiosul@gmail.com'),
    ('lucas2@gmail.com');