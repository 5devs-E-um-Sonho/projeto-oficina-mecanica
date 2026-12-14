--DANIEL
CREATE TABLE IF NOT EXISTS clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_cliente VARCHAR(50) NOT NULL,
    veiculo_id INT NOT NULL ,
    contato_id INT NOT NULL,
    FOREIGN KEY (veiculo_id) REFERENCES veiculos(id),
    FOREIGN KEY (contato_id) REFERENCES contatos_cliente(id)
);

INSERT INTO clientes (nome_cliente, veiculo_id, contato_id)
VALUES     
    ('Raquel', 1, 1),
    ('Sofia', 2, 2),
    ('Pedro', 3, 3),
    ('Julia', 4, 4),
    ('Josepe', 5, 5),
    ('João', 6,  6),
    ('Eduardo', 7, 7),
    ('Kauan', 8, 8),
    ('HemisferioSul', 9,  9),
    ('Lucas', 10, 10),
    ('Metano', 11, 11),
    ('Propano', 12, 12),
    ('Butano', 13, 13),
    ('Pentano', 14, 14),
    ('Hexano', 15, 15),
    ('Heptano', 16, 16),
    ('Octano', 17, 17),
    ('DomPedroII', 18, 18),
    ('2,3-dimetil-hexano-1,6-diol', 19, 19),
    ("Ypsilon", 20, 20),
    ("Dablio", 21, 21);


