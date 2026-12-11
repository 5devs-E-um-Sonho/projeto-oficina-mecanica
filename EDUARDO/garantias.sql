CREATE TABLE garantias(
    id int AUTO_INCREMENT PRIMARY KEY,
    id_pecas INT NOT NULL,
    tempo_garantia ENUM ("3 a 6 meses", "6 meses a 1 ano", "2 a 5 anos") NOT NULL,
    FOREIGN KEY (id_pecas) REFERENCES pecas_utilizadas(id)
);

INSERT INTO garantias (id_pecas, tempo_garantia)
VALUES
(1, '2 a 5 anos'),
(2, '6 meses a 1 ano'),
(3, '3 a 6 meses'),
(4, '3 a 6 meses'),
(5, '3 a 6 meses'),
(6, '6 meses a 1 ano'),
(7, '6 meses a 1 ano'),
(8, '3 a 6 meses'),
(9, '2 a 5 anos'),
(10, '2 a 5 anos'),
(11, '6 meses a 1 ano'),
(12, '2 a 5 anos'),
(13, '6 meses a 1 ano'),
(14, '2 a 5 anos'),
(15, '3 a 6 meses'),
(16, '3 a 6 meses'),
(17, '2 a 5 anos'),
(18, '3 a 6 meses'),
(19, '6 meses a 1 ano'),
(20, '2 a 5 anos');