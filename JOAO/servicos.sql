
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
('Troca de oleo', 'Substituicao do oleo do motor e verificacao do nivel.', '08:00:00', '00:30:00', 120.00),
('Alinhamento', 'Ajuste dos angulos das rodas para melhorar a dirigibilidade.', '08:30:00', '00:45:00', 90.00),
('Balanceamento', 'Correcao do balanceamento das rodas do veiculo.', '09:00:00', '00:30:00', 70.00),
('Troca de pneus', 'Remocao dos pneus antigos e instalacao de pneus novos.', '09:30:00', '01:00:00', 180.00),
('Revisao de freios', 'Inspecao dos componentes do sistema de freios.', '10:00:00', '01:00:00', 150.00),
('Troca de bateria', 'Remocao da bateria antiga e instalacao de uma nova.', '10:30:00', '00:30:00', 80.00),
('Limpeza de bicos', 'Limpeza dos bicos injetores do sistema de alimentacao.', '11:00:00', '01:00:00', 160.00),
('Troca de amortecedores', 'Substituicao dos amortecedores dianteiros ou traseiros.', '11:30:00', '02:00:00', 250.00),
('Revisao de suspensao', 'Verificacao das pecas e componentes da suspensao.', '12:00:00', '01:30:00', 190.00),
('Troca de correia', 'Substituicao da correia do motor conforme necessidade.', '13:00:00', '02:00:00', 280.00),
('Higienizacao do ar', 'Limpeza do sistema de ventilacao e ar condicionado.', '13:30:00', '01:00:00', 130.00),
('Troca de velas', 'Substituicao das velas de ignicao do motor.', '14:00:00', '00:45:00', 110.00),
('Diagnostico eletronico', 'Analise dos sistemas eletronicos utilizando scanner automotivo.', '14:30:00', '00:40:00', 100.00),
('Troca de filtro de ar', 'Remocao e substituicao do filtro de ar do motor.', '15:00:00', '00:20:00', 65.00),
('Revisao do sistema de arrefecimento', 'Verificacao do radiador, mangueiras e liquido de arrefecimento.', '15:30:00', '01:00:00', 140.00),
('Manutencao do motor', 'Verificacao geral dos componentes e funcionamento do motor.', '10:30:00', '02:00:00', 400.00),
('Troca de pistao', 'Substituicao dos pistoes do motor devido ao desgaste.', '08:00:00', '03:00:00', 700.00),
('Troca filtro da bomba de combustível', 'Substituição do filtro da bomba previsto em revisão', '09:00:00', '01:00:00', 200.00),
('Troca da bomba de combustível', 'Substituição da bomba de combustível previsto em revisão', '11:00:00', '01:00:00', 200.00),
('Troca de aneis do motor', 'Substituicao dos aneis dos pistoes para melhorar a vedacao dos cilindros.', '08:30:00', '03:00:00', 550.00),
('Troca de virabrequim', 'Substituicao do virabrequim responsavel pelo movimento do motor.', '09:00:00', '04:00:00', 900.00),
('Troca de comando de valvulas', 'Substituicao do comando responsavel pelo acionamento das valvulas.', '09:30:00', '02:00:00', 480.00),
('Troca de correia dentada', 'Substituicao da correia responsavel pela sincronizacao do motor.', '10:00:00', '02:00:00', 350.00);




