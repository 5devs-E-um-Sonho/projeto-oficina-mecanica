--DANIEL
CREATE TABLE IF NOT EXISTS clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_cliente VARCHAR(50) NOT NULL
);

INSERT INTO clientes (nome_cliente)
VALUES ("Raquel"),
    ("Sofia"),
    ("Pedro"),
    ("Julia"),
    ("Josepe"),
    ("João"),
    ("Eduardo"),
    ("Kauan"),
    ("HemisferioSul"),
    ("Lucas");

