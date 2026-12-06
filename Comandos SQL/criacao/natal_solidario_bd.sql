-- Criacao do banco de dados
CREATE DATABASE natal_solidario;

-- 1. Tabela Campus Pastoral
CREATE TABLE campus_pastoral (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome_campus VARCHAR(100) NOT NULL,
    endereco VARCHAR(255) NOT NULL,
    ponto_coleta VARCHAR(100) NOT NULL,
    telefone CHAR(15)
);

-- 2. Tabela Projeto de Extensao
CREATE TABLE projeto_extensao (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nome_projeto VARCHAR(100) NOT NULL,
    professor_resp VARCHAR(100) NOT NULL,
    campanha_ano INT NOT NULL
);

-- 3. Tabela Doador
CREATE TABLE doador (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    cpf_cnpj VARCHAR(14),
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    tipo_doador VARCHAR(30) NOT NULL,
    telefone CHAR(15)
);

-- 4. Tabela Receptor
CREATE TABLE receptor (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    cpf_nis_cnpj VARCHAR(14),
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(255) NOT NULL,
    qtd_dependentes INT NOT NULL,
    tipo_receptor VARCHAR(30) NOT NULL
);

-- 5. Tabela Categoria Item
CREATE TABLE categoria_item (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    descricao VARCHAR(50) NOT NULL
);

-- 6. Tabela Item
CREATE TABLE item (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_categoria UUID NOT NULL,
    descricao VARCHAR(100) NOT NULL,
    CONSTRAINT fk_item_categoria FOREIGN KEY (id_categoria) 
        REFERENCES categoria_item(id)
);

-- 7. Tabela Doacao
CREATE TABLE doacao (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_doador UUID NOT NULL,
    id_campus UUID NOT NULL,
    data_doacao DATE NOT NULL,
    CONSTRAINT fk_doacao_doador FOREIGN KEY (id_doador) 
        REFERENCES doador(id),
    CONSTRAINT fk_doacao_campus FOREIGN KEY (id_campus) 
        REFERENCES campus_pastoral(id)
);

-- 8. Tabela Associativa Item_Doacao
CREATE TABLE item_doacao (
    id_doacao UUID NOT NULL,
    id_item UUID NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    data_validade DATE NOT NULL,
    PRIMARY KEY (id_doacao, id_item),
    CONSTRAINT fk_item_doacao_doacao FOREIGN KEY (id_doacao) 
        REFERENCES doacao(id),
    CONSTRAINT fk_item_doacao_item FOREIGN KEY (id_item) 
        REFERENCES item(id)
);

-- 9. Tabela Distribuicao
CREATE TABLE distribuicao (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_projeto_extensao UUID NULL,
    id_receptor UUID NOT NULL,
    id_campus UUID NOT NULL,
    data_entrega DATE NOT NULL,
    CONSTRAINT fk_distribuicao_projeto FOREIGN KEY (id_projeto_extensao) 
        REFERENCES projeto_extensao(id),
    CONSTRAINT fk_distribuicao_receptor FOREIGN KEY (id_receptor) 
        REFERENCES receptor(id),
    CONSTRAINT fk_distribuicao_campus FOREIGN KEY (id_campus) 
        REFERENCES campus_pastoral(id)
);

-- 10. Tabela Associativa Item_Distribuicao
CREATE TABLE item_distribuicao (
    id_item UUID NOT NULL,
    id_distribuicao UUID NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    PRIMARY KEY (id_item, id_distribuicao),
    CONSTRAINT fk_item_distribuicao_item FOREIGN KEY (id_item) 
        REFERENCES item(id),
    CONSTRAINT fk_item_distribuicao_distribuicao FOREIGN KEY (id_distribuicao) 
        REFERENCES distribuicao(id)
);