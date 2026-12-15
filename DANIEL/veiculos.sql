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
 ('C180', 'BCD0K34', 2024, 'Branco'),
 ('X5', 'CH40000', 2001, 'Prata'),
 ('SW4', 'C2H6000', 2002, 'Preto'),
 ('City', 'C3H8000', 2003, 'Roxo'),
 ('Chevette', 'C4Hdez0', 2004, 'Violeta'),
 ('Gol', 'C5H1200', 2005, 'Vermelho'),
 ('Ka', 'C6H14000', 2006, 'Bege'),
 ('Argo', 'C7H1600', 2007, 'Preto'),
 ('Creta', 'C8H18000', 2008, 'Prata'),
 ('Kicks', 'LALALAA', 2026, 'Rosa'),
 ('Cla', 'ILOVEAU', 2000, 'Cinza'),
 ('Fusca', 'XYZ1A21', 2010, 'Verde');