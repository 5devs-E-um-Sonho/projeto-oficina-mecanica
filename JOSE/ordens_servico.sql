


CREATE TABLE IF NOT EXISTS ordens_servico (

id INT AUTO_INCREMENT PRIMARY KEY,
veiculo_id INT NOT NULL,
status_id INT NOT NULL,
funcionario_id INT NOT NULL,
FOREIGN KEY (veiculo_id) REFERENCES veiculos(id),
FOREIGN KEY (funcionario_id) REFERENCES funcionarios(id),
FOREIGN KEY (status_id) REFERENCES status_ordem(id),
data_abertura DATETIME,
data_fechamento DATETIME DEFAULT NULL
);




