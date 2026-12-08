--DANIEL
CREATE TABLE IF NOT EXISTS clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_cliente VARCHAR(50) NOT NULL
);

INSERT INTO clientes (nome_cliente, veiculo_id)
VALUES ("Raquel", 1, "raquel@gmail.com"),
    ("Sofia", 2, "sofia@gmail.com"),
    ("Pedro", 3, "pedro@gmail.com"),
    ("Julia", 4, "julia@gmail.com"),
    ("Josepe", 5, "josepe@gmail.com"),
    ("João", 6, "joao@gmail.com"),
    ("Eduardo", 7, "eduardo@gmail.com"),
    ("Kauan", 8,, "kauan@gmail.com"),
    ("HemisferioSul", 9, "hemisferiosul@gmail.com"),
    ("Lucas", 10, "lucas2@gmail.com");

