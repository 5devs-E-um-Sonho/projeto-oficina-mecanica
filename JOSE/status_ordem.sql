CREATE TABLE status_ordem (
id INT AUTO_INCREMENT PRIMARY KEY,
estado VARCHAR(50) NOT NULL
);


INSERT INTO status_ordem (estado)
VALUES
('aguardando'),
('em_andamento'),
('finalizado');