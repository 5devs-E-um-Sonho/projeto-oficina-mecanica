----------------------------------------------------------------

CREATE TABLE IF NOT EXISTS especialidades (
id INT AUTO_INCREMENT PRIMARY KEY,
especialidade VARCHAR(110) NOT NULL,
descricao TEXT
);

CREATE TABLE status_ordem (
id INT AUTO_INCREMENT PRIMARY KEY,
estado VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS modelos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fabricante VARCHAR(50) NOT NULL,
    modelo  VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE pecas_utilizadas(
    id INT PRIMARY KEY, 
    nome VARCHAR(120)NOT NULL,
    valor DECIMAL (10,2) NOT NULL,
    quantidade INT NOT NULL,
    especificacao TEXT NOT NULL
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
    nome_cliente VARCHAR(50) NOT NULL
);
------------------------------------------------------------

CREATE TABLE IF NOT EXISTS funcionarios (
id INT AUTO_INCREMENT PRIMARY KEY,
funcionario_nome VARCHAR(167) NOT NULL,
especialidade_id INT NOT NULL,
FOREIGN KEY (especialidade_id) REFERENCES especialidades(id)
);

CREATE TABLE IF NOT EXISTS contatos_cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    contato_cliente VARCHAR(100) UNIQUE NOT NULL,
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

CREATE TABLE pagamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_nome INT,
    id_valor INT,
    FOREIGN KEY (id_nome) REFERENCES pecas_utilizadas(id),
    FOREIGN KEY (id_valor) REFERENCES pecas_utilizadas(id),
    pagamento BOOLEAN DEFAULT 1
);

CREATE TABLE IF NOT EXISTS compras_pecas (
    id_compra INT AUTO_INCREMENT PRIMARY KEY,
    id_fornecedor INT NOT NULL,
    data_compra DATE NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (id_fornecedor) REFERENCES fornecedores(id)
);

-----------------------------------------------------------------

CREATE TABLE IF NOT EXISTS ordens_servico (
id INT AUTO_INCREMENT PRIMARY KEY,

veiculo_id INT NOT NULL,
status_id INT NOT NULL,
funcionario_id INT NOT NULL,
FOREIGN KEY (veiculo_id) REFERENCES veiculos(id),
FOREIGN KEY (funcionario_id) REFERENCES funcionarios(id),
FOREIGN KEY (status_id) REFERENCES status_ordem(id),
data_abertura DATETIME,
data_fechamento DATETIME DEFAULT NULL
);

CREATE TABLE orcamentos(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_nome_cliente INT NOT NULL,
    id_veiculos INT NOT NULL,
    id_pecas_utilizadas INT,
    a_pagar DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_nome_cliente) REFERENCES clientes(id),
    FOREIGN KEY (id_veiculos) REFERENCES veiculos(id),
    FOREIGN KEY (id_pecas_utilizadas) REFERENCES pecas_utilizadas(id)
);

-----------------------------------------------------------------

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

------------------------------------------------------------------
------------------------------------------------------------------
------------------------------------------------------------------
--INSERIR DADOS: 
aaaaaaaaaaaaaaaaaaa
nbbbbbbbbbbbbbbbb



------------------------------------------------------------------
------------------------------------------------------------------
------------------------------------------------------------------
--ALTERAR DADOS:
alterasndo carro do clinte de id 1
UPDATE clientes SET carro_id = 3 WHERE id = 1;
