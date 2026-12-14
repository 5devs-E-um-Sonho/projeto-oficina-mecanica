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
(3, 3);