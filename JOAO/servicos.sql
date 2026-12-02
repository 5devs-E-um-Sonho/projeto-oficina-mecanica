
CREATE TABLE IF NOT EXISTS servicos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_servico VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT,
    hora_inicio TIME NOT NULL,
    tempo_estimado TIME NOT NULL,
    entrega TIME GENERATED ALWAYS AS (ADDTIME(hora_inicio, tempo_estimado)) STORED,
    valor DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS servicos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_servico VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT,
    hora_inicio TIME NOT NULL,
    tempo_estimado TIME NOT NULL,
    entrega TIME GENERATED ALWAYS AS (ADDTIME(hora_inicio, tempo_estimado)) STORED,
    valor DECIMAL(10,2) NOT NULL
);

INSERT INTO servicos (nome_servico, descricao, hora_inicio, tempo_estimado, valor)
VALUES 
('clinico geral', '• Diagnóstico inicial. Identifica barulhos, vazamentos, luzes acesas no painel e falhas de funcionamento.
• Manutenção preventiva. Realiza troca de óleo, filtros, velas, correias e fluídos.
• Reparos básicos e intermediários. Cuida de freios, suspensão, embreagem e pequenos ajustes no motor.
• Encaminhamento. Quando o defeito exige equipamentos específicos ou conhecimento profundo em uma área — como câmbio automático, injeção eletrônica complexa, ar-condicionado ou funilaria —, ele encaminha o carro para um mecânico especialista.', 
CURTIME(), '00:15:00', 25.00),


