--DANIEL--
CREATE TABLE IF NOT EXISTS veiculos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    modelo_carro_cliente VARCHAR(50) NOT NULL,
    FOREIGN KEY (modelo_carro_cliente) REFERENCES modelos(modelo),
    placa VARCHAR(8) UNIQUE NOT NULL,
    ano YEAR NOT NULL,
    cor VARCHAR(30) 
);

INSERT INTO veiculos (modelo_carro_cliente, placa, ano, cor)
VALUES
    ('Corolla', 'ABC1A23', 2022, 'Prata'),
    ('Civic', 'DEF2B34', 2023, 'Preto'),
    ('Onix', 'GHI3C45', 2021, 'Branco'),
    ('Golf', 'JKL4D56', 2020, 'Azul'),
    ('Mustang', 'MNO5E67', 2024, 'Vermelho'),
    ('Uno', 'PQR6F78', 2015, 'Branco'),
    ('HB20', 'STU7G89', 2022, 'Cinza'),
    ('Sentra', 'VWX8H90', 2023, 'Prata'),
    ('320i', 'YZA9J12', 2021, 'Preto'),
    ('C180', 'BCD0K34', 2024, 'Branco');