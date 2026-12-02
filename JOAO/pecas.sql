CREATE TABLE IF NOT EXISTS pecas (
    id_peca INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    descricao TEXT,
    preco_custo DECIMAL(10,2)
);

INSERT INTO pecas (nome, descricao, preco_custo)
VALUES
('Pneus', 299.90, 20, 'novo'),
('Virabrequim', 420.70, 7, 'novo'),
('Correia Dentada', 80.00, 12, 'novo'),
('Pistao', 329.99, 5, 'novo'),
('Retificação', 2345.00, 1, 'retificação completa'),
('Radiador de água', 350.00, 3, 'usado'),
('Bomba de combustível', 100.50, 2, 'nova e seminova');