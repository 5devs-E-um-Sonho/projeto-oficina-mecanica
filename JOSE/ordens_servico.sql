CREATE TABLE IF NOT EXISTS ordens_servico (

id INT AUTO_INCREMENT PRIMARY KEY,
veiculo_id INT NOT NULL,
status_id INT NOT NULL,
funcionario_id INT NOT NULL,
orcamento_id INT NOT NULL,
FOREIGN KEY (veiculo_id) REFERENCES veiculos(id),
FOREIGN KEY (funcionario_id) REFERENCES funcionarios(id),
FOREIGN KEY (status_id) REFERENCES status_ordem(id),
FOREIGN KEY (orcamento_id) REFERENCES orcamentos(id),

data_abertura DATETIME,
data_fechamento DATETIME DEFAULT NULL
);

INSERT INTO ordens_servico (veiculo_id, status_id, orcamento_id, funcionario_id, data_abertura, data_fechamento)
VALUES
(1, 1, 1, 6, '2026-12-01 23:50:56', '2027-01-30 23:50:56'),
(2, 2, 2, 2, '2026-12-02 00:07:09', '2027-01-31 21:07:09'),
(3, 1, 3, 2, '2027-02-01 21:28:29', '2027-02-28 21:28:29'),
(4, 3, 4, 19, '2026-11-01 21:33:35', '2026-11-17 21:33:35'),
(5, 3, 5, 20, '2026-10-23 21:46:45', '2026-11-10 21:46:45'),
(8, 2, 6, 4, '2026-11-28 19:02:38', '2026-12-09 19:02:38'),
(9, 1, 7, 13, '2026-12-11 19:11:03', '2026-12-20 19:11:03'),
(10, 1, 8, 9, '2027-01-06 19:26:48', '2027-01-09 19:26:48'),
(6, 3, 9, 3, '2026-11-02 21:53:53', '2026-11-06 21:53:53');

INSERT INTO ordens_servico (veiculo_id, status_id, orcamento_id, funcionario_id, data_abertura, data_fechamento)
VALUES
(12, 3, 10, 9, '2026-12-10 21:20:04', '2026-12-11 09:30:04'),
(13, 3, 11, 19, '2026-12-11 21:26:05', '2026-12-12 07:26:05'),
(14, 3, 12, 6, '2026-12-10 21:26:05', '2026-12-11 09:26:05'),
(7, 3, 13, 13, '2026-12-10 11:37:42', '2026-12-10 15:37:42'),
(11, 3, 14, 20, '2026-12-10 00:37:42', '2026-12-10 00:37:42'),
(15, 3, 15, 2, '2026-12-11 10:42:15', '2026-12-13 08:42:15'),
(16, 3, 16, 12, '2026-12-11 14:42:15', '2026-12-11 15:42:15'),
(17, 3, 17, 7, '2026-12-12 08:46:52', '2026-12-12 17:46:52'),
(18, 3, 18, 1, '2026-12-12 07:46:52', '2026-12-12 09:46:52'),
(19, 3, 19, 1, '2026-12-13 12:53:05', '2026-12-13 15:53:05'),
(20, 3, 20, 5, '2026-12-12 15:53:05', '2026-12-12 18:53:05'),
(7, 3, 21, 8, '2026-12-13 18:01:30', '2026-12-14 08:01:30');











