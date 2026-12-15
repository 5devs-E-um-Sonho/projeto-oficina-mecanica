--criaçao
-----------------------NIVEL1
CREATE TABLE IF NOT EXISTS pecas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    preco_custo DECIMAL(10,2),
    quantidade INT,
    descricao TEXT
);

CREATE TABLE IF NOT EXISTS especialidades (
    id INT AUTO_INCREMENT PRIMARY KEY,
    especialidade VARCHAR(110) NOT NULL,
    descricao TEXT
);

CREATE TABLE IF NOT EXISTS status_ordem (
    id INT AUTO_INCREMENT PRIMARY KEY,
    estado VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS modelos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fabricante VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL UNIQUE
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

CREATE TABLE IF NOT EXISTS fornecedores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj VARCHAR(18) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_cliente VARCHAR(50) NOT NULL,
    veiculo_id INT NOT NULL ,
    contato_id INT NOT NULL,
    FOREIGN KEY (veiculo_id) REFERENCES veiculos(id),
    FOREIGN KEY (contato_id) REFERENCES contatos_cliente(id)
);

----------------------NIVEL2
CREATE TABLE IF NOT EXISTS estoque_pecas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_peca INT NOT NULL UNIQUE,
    quantidade_atual INT NOT NULL DEFAULT 0,
    estoque_minimo INT NOT NULL DEFAULT 0,
    FOREIGN KEY (id_peca) REFERENCES pecas(id)
);

CREATE TABLE IF NOT EXISTS pecas_utilizadas (
    id INT AUTO_INCREMENT PRIMARY KEY, 
    id_nome_pecas INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    quantidade INT NOT NULL,
    especificacao TEXT NOT NULL,
    FOREIGN KEY (id_nome_pecas) REFERENCES pecas(id)
);

CREATE TABLE IF NOT EXISTS funcionarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    funcionario_nome VARCHAR(167) NOT NULL,
    especialidade_id INT NOT NULL,
    cargo VARCHAR(50),
    ativo BOOLEAN DEFAULT 1,
    FOREIGN KEY (especialidade_id) REFERENCES especialidades(id)
);

CREATE TABLE IF NOT EXISTS contatos_cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    contato_cliente VARCHAR(100) UNIQUE NOT NULL,
    telefone_cliente VARCHAR(20),
    cliente_id INT NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

CREATE TABLE IF NOT EXISTS veiculos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    modelo_carro_cliente VARCHAR(100) NOT NULL,
    ano YEAR NOT NULL,
    cor VARCHAR(30),
    placa VARCHAR(8) UNIQUE NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    FOREIGN KEY (modelo_carro_cliente) REFERENCES modelos(modelo)
);

CREATE TABLE IF NOT EXISTS compras_pecas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_fornecedor INT NOT NULL,
    data_compra DATE NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (id_fornecedor) REFERENCES fornecedores(id)
);

CREATE TABLE IF NOT EXISTS pagamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    pagamento ENUM('Pago', 'Aguardando', 'Cancelado') NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id)
);

---------------NIVEL3
CREATE TABLE IF NOT EXISTS funcionario_especialidade (
    funcionario_id INT,
    especialidade_id INT,
    PRIMARY KEY (funcionario_id, especialidade_id),
    FOREIGN KEY (funcionario_id) REFERENCES funcionarios(id),
    FOREIGN KEY (especialidade_id) REFERENCES especialidades(id)
);

CREATE TABLE IF NOT EXISTS movimentacoes_pecas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_peca INT NOT NULL,
    id_uso INT NULL UNIQUE,
    tipo VARCHAR(20) NOT NULL,
    quantidade INT NOT NULL,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    origem VARCHAR(100),
    FOREIGN KEY (id_peca) REFERENCES pecas(id),
    FOREIGN KEY (id_uso) REFERENCES pecas_utilizadas(id)
);

CREATE TABLE IF NOT EXISTS itens_compra (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_compra INT NOT NULL,
    id_peca INT NOT NULL,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_compra) REFERENCES compras_pecas(id),
    FOREIGN KEY (id_peca) REFERENCES pecas(id)
);

CREATE TABLE IF NOT EXISTS garantias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_pecas INT NOT NULL,
    tempo_garantia ENUM ('3 a 6 meses', '6 meses a 1 ano', '2 a 5 anos') NOT NULL,
    FOREIGN KEY (id_pecas) REFERENCES pecas_utilizadas(id)
);

CREATE TABLE IF NOT EXISTS orcamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_veiculos INT NOT NULL,
    id_servicos INT NOT NULL,
    id_pecas_utilizadas INT NOT NULL,
    a_pagar DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id),
    FOREIGN KEY (id_veiculos) REFERENCES veiculos(id),
    FOREIGN KEY (id_servicos) REFERENCES servicos(id),
    FOREIGN KEY (id_pecas_utilizadas) REFERENCES pecas_utilizadas(id)
);

---------------------NIVEL4
CREATE TABLE IF NOT EXISTS aprovacoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_orcamento INT NOT NULL,
    status ENUM ('Aprovado', 'Reprovado', 'Em Andamento'),
    FOREIGN KEY (id_orcamento) REFERENCES orcamentos(id)
);

CREATE TABLE IF NOT EXISTS ordens_servico (
    id INT AUTO_INCREMENT PRIMARY KEY,
    veiculo_id INT NOT NULL,
    status_id INT NOT NULL,
    orcamento_id INT,
    funcionario_id INT NOT NULL,
    data_abertura DATETIME,
    data_fechamento DATETIME DEFAULT NULL,
    FOREIGN KEY (veiculo_id) REFERENCES veiculos(id),
    FOREIGN KEY (funcionario_id) REFERENCES funcionarios(id),
    FOREIGN KEY (status_id) REFERENCES status_ordem(id),
    FOREIGN KEY (orcamento_id) REFERENCES orcamentos(id)
);

------------------NIVEL5
CREATE TABLE IF NOT EXISTS diagnosticos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_ordem INT NOT NULL,
    descricao TEXT,
    data_diagnostico DATE,
    FOREIGN KEY (id_ordem) REFERENCES ordens_servico(id)
);

CREATE TABLE IF NOT EXISTS historico_status (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_ordem INT NOT NULL,
    id_status INT NOT NULL,
    data_hora DATETIME,
    observacao TEXT,
    FOREIGN KEY (id_ordem) REFERENCES ordens_servico(id),
    FOREIGN KEY (id_status) REFERENCES status_ordem(id)
);

CREATE TABLE IF NOT EXISTS itens_servico_ordem (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_ordem INT NOT NULL,
    id_servico INT NOT NULL,
    id_funcionario INT NOT NULL,
    tempo DECIMAL(6,2),
    valor_cobrado DECIMAL(10,2),
    FOREIGN KEY (id_ordem) REFERENCES ordens_servico(id),
    FOREIGN KEY (id_servico) REFERENCES servicos(id),
    FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id)
);

-------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------
--insertar
-------------------NIVEL1
INSERT INTO pecas (nome, preco_custo, quantidade, descricao) VALUES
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

INSERT INTO especialidades (especialidade, descricao) VALUES 
('clinico geral', 'é o profissional polivalente. Faz revisões basicas, troca de oleo, correias, filtros, freios e suspensão simples'),
('retificador', 'especialista em mecanica pesada. Sabe desmontar motores por completo, fazer medições de precisão, ajustar folgas e montar cabeçotes e blocos'),
('diagnosticador', 'domina o uso de scanner automotivo, osciloscopio, leitura de diagramas eletricos e analise de gases para achar falhas intermitentes sem ficar trocando peças por tentativa e erro'),
('autoeletrico', 'focado exclusivamente na parte eletrica: alternadores, motores de partida, chicotes, curtos-circuitos, fusiveis e iluminação'),
('cambista', 'focado em caixas de câmbio manuais, automatizadas ou automaticas(que exigem conhecimento em hidraulica e eletronica de mecatronica)'),
('alinhador', 'especialista em geometria veicular (cambagem, caster, convergencia) e diagnostico fino de ruidos e folgas na suspensão e direção'),
('tecnico em ar-condicionado', 'especializado em climatização automotiva, manuseio de gases refrigerantes, testes de pressão e reparo de compressores'),
('funileiro-pintor_automotivo', 'profissional da estetica estrutural.'),
('auxiliar', 'profissional em inicio de carreira que auxilia na desmontagem basica, limpeza de peças, organização de ferramentas e serviços rapidos');

INSERT INTO status_ordem (estado) VALUES
('aguardando'),
('em_andamento'),
('finalizado');

INSERT INTO modelos (fabricante, modelo) VALUES
('Toyota', 'Corolla'),
('Honda', 'Civic'),
('Chevrolet', 'Onix'),
('Volkswagen', 'Golf'),
('Ford', 'Mustang'),
('Fiat', 'Uno'),
('Hyundai', 'HB20'),
('Nissan', 'Sentra'),
('BMW', '320i'),
('Mercedes-Benz', 'C180'),
('Toyota', 'Hilux'),
('Honda', 'Accord'),
('Chevrolet', 'Camaro'),
('Volkswagen', 'Jetta'),
('Ford', 'Ranger'),
('Fiat', 'Argo'),
('Hyundai', 'Tucson'),
('Nissan', 'Kicks'),
('BMW', 'X5'),
('Mercedes-Benz', 'GLA 200'),
('Toyota', 'SW4'),
('Honda', 'City'),
('Chevrolet', 'Chevette'),
('Volkswagen', 'Gol'),
('Ford', 'Ka'),
('Hyundai', 'Creta'),
('Mercedes-Benz', 'Cla'),
('Volkswagen', 'Fusca');

INSERT INTO servicos (nome_servico, descricao, hora_inicio, tempo_estimado, valor) VALUES 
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

INSERT INTO fornecedores (nome, cnpj, telefone, email) VALUES
('Auto Peças Brasil', '12.345.678/0001-01', '(11) 3333-1001', 'vendas@autopecasbrasil.com'),
('Distribuidora Freio Forte', '23.456.789/0001-02', '(11) 3333-1002', 'contato@freioforte.com'),
('Lubrificantes Rocha', '34.567.890/0001-03', '(19) 3333-1003', 'pedidos@lubrocha.com'),
('Elétrica Automotiva Silva', '45.678.901/0001-04', '(11) 3333-1004', 'silva@eletricaauto.com'),
('Suspensão Total', '56.789.012/0001-05', '(13) 3333-1005', 'vendas@suspensaototal.com'),
('Pneus e Rodas Center', '67.890.123/0001-06', '(11) 3333-1006', 'contato@pneuscenter.com'),
('Filtros Nacional', '78.901.234/0001-07', '(15) 3333-1007', 'comercial@filtrosnacional.com'),
('Clima Car Peças', '89.012.345/0001-08', '(11) 3333-1008', 'vendas@climacar.com'),
('Motorpeças Paulista', '90.123.456/0001-09', '(11) 3333-1009', 'vendas@motorpecas.com'),
('Embreagens União', '01.234.567/0001-10', '(11) 3333-1010', 'contato@embreagensuniao.com'),
('Rolamentos Precisão', '11.222.333/0001-11', '(19) 3333-1011', 'vendas@rolprecisao.com'),
('Baterias Energia Total', '22.333.444/0001-12', '(11) 3333-1012', 'pedidos@energiatotal.com'),
('Juntas e Vedações Sul', '33.444.555/0001-13', '(41) 3333-1013', 'comercial@juntassul.com'),
('Arrefecimento Master', '44.555.666/0001-14', '(11) 3333-1014', 'vendas@arrefmaster.com'),
('Ignição Prime', '55.666.777/0001-15', '(11) 3333-1015', 'contato@ignicaoprime.com'),
('Distribuidora Ponto Auto', '66.777.888/0001-16', '(13) 3333-1016', 'vendas@pontoauto.com'),
('Mega Peças Diadema', '77.888.999/0001-17', '(11) 3333-1017', 'contato@megapecas.com'),
('Comercial Freios Rápido', '88.999.000/0001-18', '(11) 3333-1018', 'vendas@freiosrapido.com'),
('Peças Importadas Lima', '99.000.111/0001-19', '(11) 3333-1019', 'lima@pecasimportadas.com'),
('Auto Center Atacado', '10.111.222/0001-20', '(15) 3333-1020', 'atacado@autocenter.com');

INSERT INTO clientes (nome_cliente, veiculo_id, contato_id)
VALUES     
    ('Raquel', 1, 1),
    ('Sofia', 2, 2),
    ('Pedro', 3, 3),
    ('Julia', 4, 4),
    ('Josepe', 5, 5),
    ('João', 6,  6),
    ('Eduardo', 7, 7),
    ('Kauan', 8, 8),
    ('HemisferioSul', 9,  9),
    ('Lucas', 10, 10),
    ('Metano', 11, 11),
    ('Propano', 12, 12),
    ('Butano', 13, 13),
    ('Pentano', 14, 14),
    ('Hexano', 15, 15),
    ('Heptano', 16, 16),
    ('Octano', 17, 17),
    ('DomPedroII', 18, 18),
    ('2,3-dimetil-hexano-1,6-diol', 19, 19),
    ("Ypsilon", 20, 20),
    ("Dablio", 21, 21);

-----------------NIVEL2
INSERT INTO estoque_pecas (id_peca, quantidade_atual, estoque_minimo) VALUES
(1, 20, 8), (2, 7, 2), (3, 12, 4), (4, 5, 2), (6, 3, 1),
(7, 2, 2), (8, 15, 5), (9, 10, 4), (10, 8, 3), (11, 20, 8),
(12, 6, 3), (13, 4, 6), (14, 4, 2), (15, 3, 2), (16, 5, 2),
(17, 3, 4), (18, 2, 3), (19, 2, 3), (20, 3, 1), (21, 5, 2),
(22, 3, 1), (23, 7, 3), (24, 8, 3), (25, 6, 2);

INSERT INTO pecas_utilizadas (id_nome_pecas, valor, quantidade, especificacao) VALUES
(1, 299.90, 1, 'Kit 4 pneus novos'),
(2, 420.70, 7, 'novo'),
(3, 80.00, 12, 'novo'),
(4, 329.99, 5, 'novo'),
(5, 2345.00, 1, 'retificação completa'),
(6, 350.00, 3, 'usado'),
(7, 100.50, 2, 'nova e seminova'),
(8, 35.00, 1, 'novo'),
(9, 48.90, 1, 'novo'),
(10, 42.50, 1, 'novo'),
(11, 29.90, 1, 'novo'), 
(12, 120.00, 1, 'novo'),
(13, 185.00, 1, 'novo'),
(14, 350.00 , 1, 'novo'),
(15, 290.00, 1, 'novo'),
(16, 210, 1, 'novo'),
(17, 480.00, 1, 'novo'),
(18, 650, 1, 'usado'),
(19, 420.00, 1, 'usado'),
(20, 580, 1, 'novo');

INSERT INTO funcionarios (funcionario_nome, especialidade_id, cargo, ativo) VALUES
('André', 1, 'gerente', 1),
('Luca', 2, 'operador', 1),
('José', 3, 'operador', 1),
('Daniel', 4, 'operador', 1),
('Sebastian', 5, 'operador', 1),
('Eduardo', 6, 'operador', 1),
('Danilo', 7, 'operador', 1),
('João', 8, 'operador', 1),
('Mohammed', 9, 'operador', 1),
('Felipe', 1, 'ajudante', 1),
('Brian', 2, 'ajudante', 1),
('Wesley', 3, 'ajudante', 1),
('Diney', 4, 'ajudante', 1),
('Pedro', 5, 'ajudante', 1),
('Miguel', 6, 'ajudante', 1),
('Viktor', 7, 'ajudante', 1),
('Alexandre', 8, 'ajudante', 1),
('Paulo', 9, 'ajudante', 0),
('Rebeca', 1, 'operador', 1),
('Paula', 2, 'operador', 1);

INSERT INTO contatos_cliente (contato_cliente, telefone_cliente, cliente_id) VALUES
('raquel@gmail.com', '(41)96732-8146', 1),
('sofia@gmail.com', '(41)98415-6073', 2),
('pedro@gmail.com', '(41)99600-2419', 3),
('julia@gmail.com', '(42)98871-3350', 4),
('josepe@gmail.com', '(41)99264-7777', 5),
('joao@gmail.com', '(43)99153-8827', 6),
('eduardo@gmail.com', '(41)98702-5964', 7),
('kauan@gmail.com', '(41)99347-1208', 8),
('hemisferiosul@gmail.com', '(44)98126-4593', 9),
('lucas2@gmail.com', '(41)99580-3716', 10),
('metano@gmail.com', '(41)99832-8146', 11),
('propano@gmail.com', '(41)98467-6073', 12),
('butano@gmail.com', '(41)99608-2419', 13),
('pentano@gmail.com', '(42)98991-3350', 14),
('hexano@gmail.com', '(41)99264-7180', 15),
('heptano@gmail.com', '(43)90153-0027', 16),
('octano@gmail.com', '(41)96202-5974', 17),
('dompedroii@gmail.com', '(41)90347-5209', 18),
('dimetilhexanodiol@gmail.com', '(44)97126-7793', 19),
('ypsilon@gmail.com', '(41)99567-6716', 20),
('dablio@gmail.com', '(41)98231-6047', 21);

INSERT INTO veiculos (cliente_id, modelo_carro_cliente, placa, ano, cor) VALUES
(1, 'Corolla', 'ABC1A23', 2022, 'Prata'),
(2, 'Civic', 'DEF2B34', 2023, 'Preto'),
(3, 'Onix', 'GHI3C45', 2021, 'Branco'),
(4, 'Golf', 'JKL4D56', 2020, 'Azul'),
(5, 'Mustang', 'MNO5E67', 2024, 'Vermelho'),
(6, 'Uno', 'PQR6F78', 2015, 'Branco'),
(7, 'HB20', 'STU7G89', 2022, 'Cinza'),
(8, 'Sentra', 'VWX8H90', 2023, 'Prata'),
(9, '320i', 'YZA9J12', 2021, 'Preto'),
(10, 'C180', 'BCD0K34', 2024, 'Branco'),
(11, 'X5', 'CH40000', 2001, 'Prata'),
(12, 'SW4', 'C2H6000', 2002, 'Preto'),
(13, 'City', 'C3H8000', 2003, 'Roxo'),
(14, 'Chevette', 'C4Hdez0', 2004, 'Violeta'),
(15, 'Gol', 'C5H1200', 2005, 'Vermelho'),
(16, 'Ka', 'C6H14000', 2006, 'Bege'),
(17, 'Argo', 'C7H1600', 2007, 'Preto'),
(18, 'Creta', 'C8H18000', 2008, 'Prata'),
(19, 'Kicks', 'LALALAA', 2026, 'Rosa'),
(20, 'Cla', 'ILOVEAU', 2000, 'Cinza'),
(21, 'Fusca', 'XYZ1A21', 2010, 'Verde');

INSERT INTO compras_pecas (id_fornecedor, data_compra, valor_total) VALUES
(6, '2026-10-01', 5998.00),
(1, '2026-10-05', 4594.85),
(1, '2026-10-10', 960.00),
(4, '2026-10-15', 201.00),
(8, '2026-10-20', 1050.00),
(7, '2026-10-22', 1014.00),
(15, '2026-10-24', 598.00),
(2, '2026-10-27', 1460.00),
(5, '2026-10-29', 2270.00),
(16, '2026-11-03', 1050.00),
(12, '2026-11-05', 1440.00),
(4, '2026-11-07', 1300.00),
(4, '2026-11-10', 840.00),
(10, '2026-11-12', 1740.00),
(14, '2026-11-14', 875.00),
(3, '2026-11-17', 690.00),
(13, '2026-11-19', 665.00),
(11, '2026-11-21', 680.00),
(9, '2026-11-24', 660.00),
(17, '2026-11-26', 340.00);

INSERT INTO pagamentos (id_cliente, valor, pagamento) VALUES 
(21, 299.00, 'Pago'), (20, 80.00, 'Aguardando'), (19, 2345.00, 'Pago'),
(18, 35.00, 'Cancelado'), (17, 48.90, 'Cancelado'), (16, 42.50, 'Pago'),
(15, 350.00, 'Pago'), (14, 120.70, 'Cancelado'), (13, 80.00, 'Aguardando'),
(12, 329.99, 'Aguardando'), (11, 80.00, 'Cancelado'), (10, 329.99, 'Pago'),
(9, 100.50, 'Aguardando'), (8, 29.90 , 'Pago'), (7, 2345.00, 'Pago'),
(6, 350.00, 'Aguardando'), (5, 100.50, 'Cancelado'), (4, 35.00, 'Cancelado'),
(3, 420.90, 'Pago'), (2, 580.00, 'Aguardando'), (1, 350.00, 'Pago');

----------------------NIVEL3
INSERT INTO funcionario_especialidade (funcionario_id, especialidade_id) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
(6, 6), (7, 7), (8, 8), (9, 9), (10, 1),
(11, 2), (12, 3), (13, 4), (14, 5), (15, 6),
(16, 7), (17, 8), (18, 9), (19, 1), (20, 2);

INSERT INTO movimentacoes_pecas (id_peca, id_uso, tipo, quantidade, data_hora, origem) VALUES
(1, NULL, 'ENTRADA', 20, '2026-10-01 09:00:00', 'Compra 1'),
(2, NULL, 'ENTRADA', 7, '2026-10-05 09:00:00', 'Compra 2'),
(4, NULL, 'ENTRADA', 5, '2026-10-05 09:00:00', 'Compra 2'),
(3, NULL, 'ENTRADA', 12, '2026-10-10 09:00:00', 'Compra 3'),
(7, NULL, 'ENTRADA', 2, '2026-10-15 09:00:00', 'Compra 4'),
(6, NULL, 'ENTRADA', 3, '2026-10-20 09:00:00', 'Compra 5'),
(8, NULL, 'ENTRADA', 15, '2026-10-22 09:00:00', 'Compra 6'),
(9, NULL, 'ENTRADA', 10, '2026-10-22 09:00:00', 'Compra 6'),
(11, NULL, 'ENTRADA', 20, '2026-10-24 09:00:00', 'Compra 7'),
(12, NULL, 'ENTRADA', 6, '2026-10-27 09:00:00', 'Compra 8'),
(13, NULL, 'ENTRADA', 4, '2026-10-27 09:00:00', 'Compra 8'),
(14, NULL, 'ENTRADA', 4, '2026-10-29 09:00:00', 'Compra 9'),
(15, NULL, 'ENTRADA', 3, '2026-10-29 09:00:00', 'Compra 9'),
(16, NULL, 'ENTRADA', 5, '2026-11-03 09:00:00', 'Compra 10'),
(17, NULL, 'ENTRADA', 3, '2026-11-05 09:00:00', 'Compra 11'),
(18, NULL, 'ENTRADA', 2, '2026-11-07 09:00:00', 'Compra 12'),
(19, NULL, 'ENTRADA', 2, '2026-11-10 09:00:00', 'Compra 13'),
(20, NULL, 'ENTRADA', 3, '2026-11-12 09:00:00', 'Compra 14'),
(21, NULL, 'ENTRADA', 5, '2026-11-14 09:00:00', 'Compra 15'),
(22, NULL, 'ENTRADA', 3, '2026-11-17 09:00:00', 'Compra 16'),
(23, NULL, 'ENTRADA', 7, '2026-11-19 09:00:00', 'Compra 17'),
(24, NULL, 'ENTRADA', 8, '2026-11-21 09:00:00', 'Compra 18'),
(25, NULL, 'ENTRADA', 6, '2026-11-24 09:00:00', 'Compra 19'),
(10, NULL, 'ENTRADA', 8, '2026-11-26 09:00:00', 'Compra 20');

INSERT INTO itens_compra (id_compra, id_peca, quantidade, valor_unitario) VALUES
(1, 1, 20, 299.90), (2, 2, 7, 420.70), (2, 4, 5, 329.99),
(3, 3, 12, 80.00), (4, 7, 2, 100.50), (5, 6, 3, 350.00),
(6, 8, 15, 35.00), (6, 9, 10, 48.90), (7, 11, 20, 29.90),
(8, 12, 6, 120.00), (8, 13, 4, 185.00), (9, 14, 4, 350.00),
(9, 15, 3, 290.00), (10, 16, 5, 210.00), (11, 17, 3, 480.00),
(12, 18, 2, 650.00), (13, 19, 2, 420.00), (14, 20, 3, 580.00),
(15, 21, 5, 175.00), (16, 22, 3, 230.00), (17, 23, 7, 95.00),
(18, 24, 8, 85.00), (19, 25, 6, 110.00), (20, 10, 8, 42.50);

INSERT INTO garantias (id_pecas, tempo_garantia) VALUES
(1, '2 a 5 anos'), (2, '6 meses a 1 ano'), (3, '3 a 6 meses'),
(4, '3 a 6 meses'), (5, '3 a 6 meses'), (6, '6 meses a 1 ano'),
(7, '6 meses a 1 ano'), (8, '3 a 6 meses'), (9, '2 a 5 anos'),
(10, '2 a 5 anos'), (11, '6 meses a 1 ano'), (12, '2 a 5 anos'),
(13, '6 meses a 1 ano'), (14, '2 a 5 anos'), (15, '3 a 6 meses'),
(16, '3 a 6 meses'), (17, '2 a 5 anos'), (18, '3 a 6 meses'),
(19, '6 meses a 1 ano'), (20, '2 a 5 anos');

INSERT INTO orcamentos (id_cliente, id_veiculos, id_servicos, id_pecas_utilizadas, a_pagar) VALUES 
(21, 1, 4, 1, 299.00), (20, 2, 21, 2, 420.70), (19, 3, 10, 3, 80.00),
(18, 4, 20, 4, 329.99), (17, 5, 16, 5, 2345.00), (14, 8, 1, 8, 35.00),
(13, 9, 14, 9, 48.90), (12, 10, 18, 10, 42.50), (16, 6, 15, 6, 350.00),
(10, 12, 5, 12, 120.70), (9, 13, 5, 13, 80.00), (8, 14, 8, 14, 329.99),
(15, 7, 19, 7, 100.50), (11, 11, 12, 11, 29.90), (7, 15, 8, 15, 2345.00),
(6, 16, 10, 16, 350.00), (5, 17, 6, 17, 100.50), (4, 18, 13, 18, 35.00),
(3, 19, 16, 19, 420.90), (2, 20, 16, 20, 580.00), (1, 7, 15, 6, 350.00);

-----------------------NIVEL4
INSERT INTO aprovacoes (id_orcamento, status) VALUES
(1, 'Aprovado'), (2, 'Aprovado'), (3, 'Reprovado'), (4, 'Em Andamento'),
(5, 'Reprovado'), (6, 'Em Andamento'), (7, 'Aprovado'), (8, 'Aprovado'),
(9, 'Aprovado'), (10, 'Reprovado'), (11, 'Em Andamento'), (12, 'Aprovado'),
(13, 'Em Andamento'), (14, 'Aprovado'), (15, 'Em Andamento'), (16, 'Aprovado'),
(17, 'Aprovado'), (18, 'Em Andamento'), (19, 'Aprovado'), (20, 'Reprovado');

INSERT INTO ordens_servico (veiculo_id, status_id, orcamento_id, funcionario_id, data_abertura, data_fechamento) VALUES
(1, 1, 1, 6, '2026-12-01 23:50:56', '2027-01-30 23:50:56'),
(2, 2, 2, 2, '2026-12-02 00:07:09', '2027-01-31 21:07:09'),
(3, 1, 3, 2, '2027-02-01 21:28:29', '2027-02-28 21:28:29'),
(4, 3, 4, 19, '2026-11-01 21:33:35', '2026-11-17 21:33:35'),
(5, 3, 5, 20, '2026-10-23 21:46:45', '2026-11-10 21:46:45'),
(8, 2, 6, 4, '2026-11-28 19:02:38', '2026-12-09 19:02:38'),
(9, 1, 7, 13, '2026-12-11 19:11:03', '2026-12-20 19:11:03'),
(10, 1, 8, 9, '2027-01-06 19:26:48', '2027-01-09 19:26:48'),
(6, 3, 9, 3, '2026-11-02 21:53:53', '2026-11-06 21:53:53'),
(12, 3, 10, 9, '2026-12-10 21:20:04', '2026-12-11 09:30:04'),
(13, 3, 11, 19, '2026-12-11 21:26:05', '2026-12-12 07:26:05'),
(14, 3, 12, 6, '2026-12-10 21:26:05', '2026-12-11 09:26:05'),
(7, 3, 13, 13, '2026-12-10 11:37:42', '2026-12-10 15:37:42'),
(11, 3, 14, 20, '2026-12-10 00:37:42', '2026-12-10 00:37:42'),
(15, 3, 15, 2, '2026-12-11 10:42:15', '2026-12-13 08:42:15'),
(16, 3, 16, 12, '2026-12-11 14:42:15', '2026-12-11 15:42:15'),
(17, 3, 17, 7, '2026-12-12 08:46:52', '2026-12-12 17:46:52'),
(18, 3, 18, 1, '2026-12-12 07:46:52', '2026-12-12 09:46:52'),
(19, 3, 19, 1, '2026-12-13 12:53:05', '2026-12-13 15:53:05'),
(20, 3, 20, 5, '2026-12-12 15:53:05', '2026-12-12 18:53:05'),
(7, 3, 21, 8, '2026-12-13 18:01:30', '2026-12-14 08:01:30');

-------------NIVEL5
INSERT INTO diagnosticos (id_ordem, descricao, data_diagnostico) VALUES
(1, 'Motor apresentando falhas durante a aceleracao.', '2026-12-01'),
(1, 'Necessidade de troca de oleo do motor.', '2026-12-01'),
(2, 'Desgaste identificado nas pastilhas de freio.', '2026-12-02'),
(2, 'Rodas apresentando desalinhamento.', '2026-12-02'),
(3, 'Bateria apresentando baixa carga.', '2026-12-03'),
(3, 'Falha no sistema de iluminacao.', '2026-12-03'),
(4, 'Amortecedores apresentando desgaste.', '2026-12-04'),
(4, 'Suspensao apresentando ruidos.', '2026-12-04'),
(5, 'Correia do motor necessita substituicao.', '2026-12-05'),
(5, 'Sistema de arrefecimento necessita revisao.', '2026-12-05'),
(6, 'Velas de ignicao apresentando desgaste.', '2026-12-06'),
(6, 'Filtro de ar necessita substituicao.', '2026-12-06'),
(7, 'Falha identificada no sistema eletronico.', '2026-12-07'),
(8, 'Sistema de freios necessita manutencao.', '2026-12-08'),
(9, 'Vazamento identificado no sistema de oleo.', '2026-12-08');

INSERT INTO historico_status (id_ordem, id_status, data_hora, observacao) VALUES
(1, 1, '2026-12-01 08:00:00', 'Ordem de servico aberta.'),
(1, 2, '2026-12-01 09:00:00', 'Veiculo em analise.'),
(1, 3, '2026-12-01 15:00:00', 'Servico concluido.'),
(2, 1, '2026-12-02 08:30:00', 'Ordem de servico aberta.'),
(2, 2, '2026-12-02 09:30:00', 'Manutencao iniciada.'),
(3, 1, '2026-12-03 08:00:00', 'Ordem de servico aberta.'),
(3, 2, '2026-12-03 10:00:00', 'Aguardando avaliacao tecnica.'),
(4, 1, '2026-12-04 08:00:00', 'Ordem de servico aberta.'),
(4, 2, '2026-12-04 09:00:00', 'Veiculo em manutencao.'),
(5, 1, '2026-12-05 08:00:00', 'Ordem de servico aberta.'),
(5, 2, '2026-12-05 10:00:00', 'Aguardando execucao do servico.'),
(6, 1, '2026-12-06 08:00:00', 'Ordem de servico aberta.'),
(7, 1, '2026-12-07 08:00:00', 'Ordem de servico aberta.'),
(8, 2, '2026-12-08 09:00:00', 'Servico em andamento.'),
(9, 1, '2026-12-08 10:00:00', 'Ordem de servico aberta.');

INSERT INTO itens_servico_ordem (id_ordem, id_servico, id_funcionario, tempo, valor_cobrado) VALUES
(1, 1, 10, 0.50, 120.00),
(1, 2, 11, 0.75, 90.00),
(2, 3, 12, 0.50, 70.00),
(2, 4, 13, 1.00, 180.00),
(3, 5, 14, 1.00, 150.00),
(3, 6, 15, 0.50, 80.00),
(4, 7, 16, 1.00, 160.00),
(4, 8, 17, 2.00, 250.00),
(5, 9, 18, 1.50, 190.00),
(5, 10, 19, 2.00, 280.00),
(6, 11, 20, 1.00, 130.00),
(7, 12, 1, 0.75, 110.00),
(7, 13, 2, 0.67, 100.00),
(8, 14, 3, 0.33, 65.00),
(9, 15, 4, 1.00, 140.00);

-------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------
--alteraçoes


