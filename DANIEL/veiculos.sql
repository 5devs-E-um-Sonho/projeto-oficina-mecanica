--DANIEL
CREATE TABLE IF NOT EXISTS veiculos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    modelo_carro_cliente VARCHAR(100) NOT NULL,
    ano YEAR NOT NULL,
    cor VARCHAR(30),
    placa VARCHAR(8) UNIQUE NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    FOREIGN KEY (modelo_carro_cliente) REFERENCES modelos(modelo)
);

INSERT INTO veiculos (cliente_id, modelo_carro_cliente, placa, ano, cor)
VALUES
    (1, 'Corolla', 'ABC1A23', 2022, 'Prata'),
    (2, 'Civic', 'DEF2B34', 2023, 'Preto'),
    (3, 'Onix', 'GHI3C45', 2021, 'Branco'),
    (4, 'Golf', 'JKL4D56', 2020, 'Azul'),
    (5, 'Mustang', 'MNO5E67', 2024, 'Vermelho'),
    (6, 'Uno', 'PQR6F78', 2015, 'Branco'),
    (7, 'HB20', 'STU7G89', 2022, 'Cinza'),
    (8, 'Sentra', 'VWX8H90', 2023, 'Prata'),
    (9, '320i', 'YZA9J12', 2021, 'Preto'),
    (10, 'C180', 'BCD0K34', 2024, 'Branco');

INSERT INTO veiculos (cliente_id, modelo_carro_cliente, placa, ano, cor)
VALUES
    (11, 'X5', 'CH400000', 2001, 'Prata'),
    (12, 'SW4', 'C2H60000', 2002, 'Preto'),
    (13, 'City', 'C3H80000', 2003, 'Roxo'),
    (14, 'Chevette', 'C4Hdez00', 2004, 'Violeta'),
    (15, 'Gol', 'C5H12000', 2005, 'Vermelho'),
    (16, 'Ka', 'C6H140000', 2006, 'Bege'),
    (17, 'Argo', 'C7H16000', 2007, 'Preto'),
    (18, 'Creta', 'C8H180000', 2008, 'Prata'),
    (19, 'Kicks', 'LALALALA', 2026, 'Rosa'),
    (20, 'Cla', 'ILOVEAU0', 2000, 'Cinza');
