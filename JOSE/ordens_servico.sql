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


INSERT INTO ordens_servico (veiculo_id, status_id, funcionario_id, data_abertura, data_fechamento)
VALUES
(2, 1, 15, '2026-12-01 23:50:56', '2027-01-30 23:50:56');
(2, 2, 11, '2026-12-02 00:07:09', '2027-01-31 21:07:09');
(5, 1, 11, '2027-02-01 21:28:29', '2027-02-28 21:28:29');
(7, 3, 20, '2026-11-01 21:33:35', '2026-11-17 21:33:35');
(2, 3, 19, '2026-10-23 21:46:45', '2026-11-10 21:46:45');
(5, 2, 13, '2026-11-28 19:02:38', '2026-12-09 19:02:38');
(2, 1, 22, '2026-12-11 19:11:03', '2026-12-20 19:11:03');
(4, 1, 18, '2027-01-06 19:26:48', '2027-01-09 19:26:48');
(2, 3, 12, '2026-11-02 21:53:53', '2026-11-06 21:53:53');






