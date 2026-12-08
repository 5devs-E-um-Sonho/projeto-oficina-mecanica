CREATE TABLE garantias(
    id int AUTO_INCREMENT PRIMARY KEY,
    id_pecas INT NOT NULL,
    tempo_garantia TEXT NOT NULL,
    FOREIGN KEY (id_pecas) REFERENCES pecas_utilizadas(id)
);

INSERT INTO garantias (id_pecas, tempo_garantia) VALUES
(1, '5 Anos, dependendo do uso'),
(1, '90 dias'),
(1, '3 meses a 1 ano'),
(1, '3 meses a 6 meses'),
(1, '6 meses a 1 ano'),
(1, '3 meses a 1 ano'),
(1, '3 meses a 1 ano');
