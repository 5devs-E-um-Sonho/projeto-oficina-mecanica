CREATE TABLE aprovacoes(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_orcamento INT NOT NULL,
    status ENUM ("Aprovado", "Reprovado", "Em Andamento"),
    FOREIGN KEY (id_orcamento) REFERENCES orcamentos(id)
);
