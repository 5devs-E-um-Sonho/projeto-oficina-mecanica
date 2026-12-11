CREATE TABLE IF NOT EXISTS pecas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    preco_custo DECIMAL(10,2),
    quantidade INT,
    descricao TEXT
);

INSERT INTO pecas (nome, preco_custo, quantidade, descricao)
VALUES
('Pneus', 299.90, 20, 'novo'),
('Virabrequim', 420.70, 7, 'novo'),
('Correia Dentada', 80.00, 12, 'novo'),
('Pistao', 329.99, 5, 'novo'),
('Retificação', 2345.00, 1, 'retificação completa'),
('Radiador de água', 350.00, 3, 'usado'),
('Bomba de combustível', 100.50, 2, 'nova e seminova'),
('Filtro de oleo', 35.00, 15, 'novo'),
('Filtro de ar', 48.90, 10, 'novo'),
('Filtro de combustivel', 42.50, 8, 'novo'),
('Vela de ignicao', 29.90, 20, 'novo'),
('Pastilha de freio', 120.00, 6, 'novo'),
('Disco de freio', 185.00, 4, 'novo'),
('Amortecedor dianteiro', 350.00, 4, 'novo'),
('Amortecedor traseiro', 290.00, 3, 'novo'),
('Correia dentada kit', 210.00, 5, 'novo'),
('Bateria automotiva', 480.00, 3, 'novo'),
('Alternador', 650.00, 2, 'usado'),
('Motor de partida', 420.00, 2, 'usado'),
('Embreagem kit', 580.00, 3, 'novo'),
('Bomba de agua', 175.00, 5, 'novo'),
('Bomba de oleo', 230.00, 3, 'novo'),
('Junta do cabecote', 95.00, 7, 'novo'),
('Rolamento de roda', 85.00, 8, 'novo'),
('Coxim do motor', 110.00, 6, 'novo'),
('Sensor de temperatura', 75.00, 9, 'novo'),
('Mangueira do radiador', 65.00, 10, 'novo'),
('chicote de comunicação', 200.00, 3, 'novo');

