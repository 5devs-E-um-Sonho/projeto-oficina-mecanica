CREATE TABLE aprovacoes(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_orcamento INT NOT NULL,
    status ENUM ("Aprovado", "Reprovado", "Em Andamento"),
    FOREIGN KEY (id_orcamento) REFERENCES orcamentos(id)
);

INSERT INTO aprovacoes (id_orcamento, status) VALUES
(1, 'Aprovado'),
(2, 'Aprovado'),
(3, 'Reprovado'),
(4, 'Em Andamento'),
(5, 'Reprovado'),
(6, 'Em Andamento'),
(7, 'Aprovado'),
(8, 'Aprovado'),
(9, 'Aprovado'),
(10, 'Reprovado'),
(11, 'Em Andamento'),
(12, 'Aprovado'),
(13, 'Em Andamento'),
(14, 'Aprovado'),
(15, 'Em Andamento'),
(16, 'Aprovado'),
(17, 'Aprovado'),
(18, 'Em Andamento'),
(19, 'Aprovado'),
(20, 'Reprovado');