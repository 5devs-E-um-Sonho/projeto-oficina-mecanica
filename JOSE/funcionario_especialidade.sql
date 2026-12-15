CREATE TABLE funcionario_especialidade (
funcionario_id INT,
especialidade_id INT,
FOREIGN KEY  (funcionario_id) REFERENCES funcionarios(id),
FOREIGN KEY (especialidade_id) REFERENCES especialidades(id),
PRIMARY KEY (funcionario_id, especialidade_id)
)

INSERT INTO funcionario_especialidade (funcionario_id, especialidade_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 1),
(11, 2),
(12, 3),
(13, 4),
(14, 5),
(15, 6),
(16, 7),
(17, 8),
(18, 9),
(19, 1),
(20, 2);
