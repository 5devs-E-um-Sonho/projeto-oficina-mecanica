-- Sebastian --

CREATE TABLE IF NOT EXISTS fornecedores (
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj VARCHAR(18) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(100)
);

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
