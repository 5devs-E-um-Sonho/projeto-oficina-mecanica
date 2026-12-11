--DANIEL
CREATE TABLE IF NOT EXISTS contatos_cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    contato_cliente VARCHAR(100) UNIQUE NOT NULL,
    telefone_cliente VARCHAR(100) UNIQUE NOT NULL
); 

INSERT INTO contatos_cliente (contato_cliente, telefone_cliente)
VALUES
    ('raquel@gmail.com', '(41) 99732-8146'),
    ('sofia@gmail.com', '(41) 98415-6073'),
    ('pedro@gmail.com', '(41) 99608-2419'),
    ('julia@gmail.com', '(42) 98871-3350'),
    ('josepe@gmail.com', '(41) 99264-7images'),
    ('joao@gmail.com', '(43) 99153-8827'),
    ('eduardo@gmail.com','(41) 98702-5964'),
    ('kauan@gmail.com', '(41) 99347-1208'),
    ('hemisferiosul@gmail.com','(44) 98126-4593'),
    ('lucas2@gmail.com', '(41) 99580-3716');