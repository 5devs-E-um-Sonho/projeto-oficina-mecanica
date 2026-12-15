--DANIEL
CREATE TABLE IF NOT EXISTS contatos_cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    contato_cliente VARCHAR(100) UNIQUE NOT NULL,
    telefone_cliente VARCHAR(20),
    cliente_id INT NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

INSERT INTO contatos_cliente (contato_cliente, telefone_cliente)
VALUES
    ('raquel@gmail.com', '(41)96732-8146'),
    ('sofia@gmail.com', '(41)98415-6073'),
    ('pedro@gmail.com', '(41)99600-2419'),
    ('julia@gmail.com', '(42)98871-3350'),
    ('josepe@gmail.com', '(41)99264-7777'),
    ('joao@gmail.com', '(43)99153-8827'),
    ('eduardo@gmail.com', '(41)98702-5964'),
    ('kauan@gmail.com', '(41)99347-1208'),
    ('hemisferiosul@gmail.com', '(44)98126-4593'),
    ('lucas2@gmail.com', '(41)99580-3716'),
    ('metano@gmail.com', '(41)99832-8146'),
    ('propano@gmail.com', '(41)98467-6073'),
    ('butano@gmail.com', '(41)99608-2419'),
    ('pentano@gmail.com', '(42)98991-3350'),
    ('hexano@gmail.com', '(41)99264-7180'),
    ('heptano@gmail.com', '(43)90153-0027'),
    ('octano@gmail.com', '(41)96202-5974'),
    ('dompedroii@gmail.com', '(41)90347-5209'),
    ('dimetilhexanodiol@gmail.com', '(44)97126-7793'),
    ('ypsilon@gmail.com', '(41)99567-6716'),
    ('dablio@gmail.com', '(41)98231-6047');