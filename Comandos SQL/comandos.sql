-- Criacao do banco de dados
CREATE DATABASE natal_solidario;


-- ###############################################
-- ############# CRIAÇÃO DAS TABELAS #############
-- ###############################################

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

-- ###############################################
-- ############ POPULACAO DAS TABELAS ############
-- ###############################################

-- Populacao da tabela CAMPUS_PASTORAL (8 registros)
INSERT INTO campus_pastoral (nome_campus, ponto_coleta, endereco, telefone) VALUES
('Barreiro', 'Capela Universitária Jesus Redentor', 'Av. Afonso Vaz de Melo, 1200 - Barreiro, Belo Horizonte - MG, 30640-070', '3133289532'),
('Betim', 'Capela Universitária Jesus Misericordioso', 'Rua do Rosário, 1081 - Angola, Betim - MG, 32604-115', '3135396826'),
('Contagem', 'Capela Universitária Jesus Operário', 'Rua Rio Comprido, 4580 - Cinco, Contagem - MG, 32010-025', '3133995985'),
('Coração Eucarístico', 'Capela Universitária Jesus Pão da Vida (Prédio 84) e Secretarias dos Institutos e Faculdades', 'Av. Dom José Gaspar, 500 - Coração Eucarístico, Belo Horizonte - MG, 30535-901', '3133194327'),
('Lourdes', 'Sala da Pastoral Universitária (414, 4º andar) - Prédio 3 (Edifício PIC)', 'Rua Cláudio Manoel, 1185 - Funcionários, Belo Horizonte - MG, 30140-100', '3132693219'),
('Poços de Caldas', 'Capela Universitária Jesus Peregrino', 'Av. Padre Cletus Francis Cox, 1661 - Country Club, Poços de Caldas - MG, 37714-620', '3537299240'),
('São Gabriel', 'Capela Universitária Jesus Mestre', 'Rua Walter Ianni, 255 - São Gabriel, Belo Horizonte - MG, 31980-110', '3134395220'),
('Serro', 'Capela do Campus Serro', 'Av. Santa Rita, 125 - Centro, Serro - MG, 39150-000', NULL);


-- Populacao da tabela PROJETO_EXTENSAO (20 registros)
INSERT INTO projeto_extensao (nome_projeto, professor_resp, campanha_ano) VALUES
('Inclusão Digital na Terceira Idade', 'Prof. Dr. Carlos Eduardo Mendonça', 2021),
('Apoio Jurídico Comunitário e Cidadania', 'Profa. Dra. Mariana Vasconcelos Lima', 2019),
('Educação Alimentar e Segurança Nutricional', 'Profa. Ma. Fernanda Albuquerque Costa', 2022),
('Reforço Escolar e Letramento Infantil', 'Prof. Me. Ricardo Henrique Nogueira', 2020),
('Saúde Bucal nas Escolas Públicas', 'Profa. Dra. Patrícia Rezende Teixeira', 2018),
('Arquitetura Solidária e Melhorias Habitacionais', 'Prof. Dr. Gustavo Andrade Ferreira', 2023),
('Acolhimento Psicossocial a Famílias em Vulnerabilidade', 'Profa. Dra. Luciana Guimarães Rocha', 2020),
('Fisioterapia Preventiva e Reabilitação Comunitária', 'Prof. Me. Thiago Martins Peixoto', 2021),
('Empreendedorismo Social e Economia Solidária', 'Profa. Ma. Juliana Campos Silveira', 2024),
('Horta Comunitária e Sustentabilidade Urbana', 'Prof. Dr. Fernando Augusto Bastos', 2022),
('Atenção Primária à Saúde da Mulher e da Gestante', 'Profa. Dra. Camila Moreira Tavares', 2019),
('Oficinas de Robótica e Lógica para Jovens', 'Prof. Me. Leonardo Siqueira Campos', 2025),
('Mediação de Conflitos e Direitos Humanos', 'Profa. Dra. Beatriz Castro Menezes', 2021),
('Cuidado Integral ao Idoso Institucionalizado', 'Profa. Ma. Renata Soares Drummond', 2018),
('Educação Financeira para Famílias de Baixa Renda', 'Prof. Me. André Luiz Fonseca', 2023),
('Arte, Cultura e Música na Periferia', 'Profa. Ma. Simone Vieira Cardoso', 2020),
('Saneamento Básico e Educação Ambiental', 'Prof. Dr. Marcelo Diniz Carvalho', 2022),
('Apoio Pedagógico a Jovens e Adultos (EJA)', 'Profa. Dra. Helena Cristina Moraes', 2024),
('Prevenção de Doenças Crônicas e Promoção da Saúde', 'Prof. Dr. Rodrigo Tavares Pacheco', 2025),
('Capacitação Profissional e Inserção no Mercado de Trabalho', 'Profa. Ma. Vanessa Duarte Barreto', 2026);


-- Populacao da tabela DOADOR (50 registros)
INSERT INTO doador (cpf_cnpj, nome, email, tipo_doador, telefone) VALUES
(NULL, 'Doador Anônimo', NULL, 'Anônimo', NULL),
('40506070809', 'Profa. Cláudia Regina Moura', 'claudia.moura@pucmineira.falso.com', 'Professor', '31999999923'),
('78901234567', 'Pedro Henrique Carvalho', 'pedro.carvalho@siga.pucmineira.falso.com', 'Aluno', '31999999907'),
('56789012345', 'Gabriel Martins Rocha', 'gabriel.rocha@siga.pucmineira.falso.com', 'Aluno', '31999999905'),
('89012345678', 'Larissa Fernandes Gomes', 'larissa.gomes@siga.pucmineira.falso.com', 'Aluno', '31999999908'),
('34567890000117', 'Atacadão Mineiro de Alimentos S.A.', 'social@atacadaomineiro.com.br', 'Empresa', '2412345603'),
('23456789012', 'Mariana Costa Ferreira', 'mariana.ferreira@siga.pucmineira.falso.com', 'Aluno', '31999999902'),
('44556677889', 'Fernanda Castro Moreira', 'fernanda.moreira@siga.pucmineira.falso.com', 'Aluno', '31999999914'),
('77889900112', 'Profa. Helena Maria Vasconcelos', 'helena.vasconcelos@pucmineira.falso.com', 'Professor', '31999999917'),
('51617181920', 'Aline Beatriz Machado', 'aline.machado@numerogrande.falso.br', 'Comunidade Externa', '31999999933'),
('45678901000128', 'Distribuidora Grãos de Minas Ltda', 'vendas@graosdeminas.com.br', 'Empresa', '6312345604'),
('80910111213', 'Sandra Regina Magalhães', 'sandra.magalhaes@pucmineira.falso.com', 'Funcionário', '31999999927'),
('21314151617', 'Fernando Augusto Lopes', 'fernando.lopes@numerogrande.falso.br', 'Comunidade Externa', '31999999930'),
('50607080910', 'José Antônio da Silva', 'jose.silva@pucmineira.falso.com', 'Funcionário', '31999999924'),
('88990011233', 'Natália Gonçalves Ramos', 'natalia.ramos@siga.pucmineira.falso.com', 'Aluno', '31999999939'),
('12345678000195', 'Supermercado Bom Preço BH Ltda', 'contato@bomprecobh.com.br', 'Empresa', '8612345601'),
('34567890123', 'Rafael Henrique Souza', 'rafael.souza@siga.pucmineira.falso.com', 'Aluno', '31999999903'),
('01234567890', 'Juliana Pereira Barbosa', 'juliana.barbosa@siga.pucmineira.falso.com', 'Aluno', '31999999910'),
('77889900122', 'Leonardo Augusto Fonseca', 'leonardo.fonseca@siga.pucmineira.falso.com', 'Aluno', '31999999938'),
('67890123456', 'Camila Rodrigues Lima', 'camila.lima@siga.pucmineira.falso.com', 'Aluno', '31999999906'),
('55667788990', 'Vinicius Araujo Correia', 'vinicius.correia@siga.pucmineira.falso.com', 'Aluno', '31999999915'),
('90123456789', 'Matheus Ribeiro Alves', 'matheus.alves@siga.pucmineira.falso.com', 'Aluno', '31999999909'),
('11223344556', 'Thiago Mendes Nogueira', 'thiago.nogueira@siga.pucmineira.falso.com', 'Aluno', '31999999911'),
('33445566778', 'Bruno Dias Nascimento', 'bruno.nascimento@siga.pucmineira.falso.com', 'Aluno', '31999999913'),
('41516171819', 'Rodrigo César Vieira', 'rodrigo.vieira@aeeeee.com.br', 'Comunidade Externa', '31999999932'),
('88990011223', 'Prof. Roberto Campos Monteiro', 'roberto.monteiro@pucmineira.falso.com', 'Professor', '31999999918'),
('99001122334', 'Profa. Patrícia Rezende Faria', 'patricia.faria@pucmineira.falso.com', 'Professor', '31999999919'),
('20304050607', 'Profa. Renata Guimarães Lemos', 'renata.lemos@pucmineira.falso.com', 'Professor', '31999999921'),
('81920212223', 'Ricardo Azevedo Siqueira', 'ricardo.siqueira@numerogrande.falso.br', 'Comunidade Externa', '31999999936'),
('10203040506', 'Prof. Marcelo Tavares Duarte', 'marcelo.duarte@pucmineira.falso.com', 'Professor', '31999999920'),
('66778899011', 'Isabela Cristina Pires', 'isabela.pires@siga.pucmineira.falso.com', 'Aluno', '31999999937'),
('78901234000151', 'Restaurante Sabor Universitário', 'adm@saboruniversitario.com.br', 'Empresa', '4412345607'),
('31415161718', 'Tatiana Cristina Borges', 'tatiana.borges@emailquente.com', 'Comunidade Externa', '31999999931'),
('45678901234', 'Beatriz Oliveira Santos', 'beatriz.santos@siga.pucmineira.falso.com', 'Aluno', '31999999904'),
('67890123000140', 'Farmácia Saúde & Vida Ltda', 'contato@saudeevidabh.com.br', 'Empresa', '7312345606'),
('30405060708', 'Prof. André Luiz Cunha', 'andre.cunha@pucmineira.falso.com', 'Professor', '31999999922'),
('56789012000139', 'Livraria e Papelaria Acadêmica', 'gerencia@livrariaacademica.com.br', 'Empresa', '9512345605'),
('71819202122', 'Daniela Soares Amaral', 'daniela.amaral@numerogrande.falso.br', 'Comunidade Externa', '31999999935'),
('12131415161', 'Luciana Helena Freitas', 'luciana.freitas@pucmineira.falso.com', 'Funcionário', '31999999929'),
('61718192021', 'Gustavo Henrique Prado', 'gustavo.prado@visaoexterna.com', 'Comunidade Externa', '31999999934'),
('91011121314', 'Marcos Vinícius Peixoto', 'marcos.peixoto@pucmineira.falso.com', 'Funcionário', '31999999928'),
('12345678901', 'Lucas Gabriel Almeida', 'lucas.almeida@siga.pucmineira.falso.com', 'Aluno', '31999999901'),
('23456789000106', 'Padaria e Confeitaria Pão Quente', 'sac@paoquentebh.com.br', 'Empresa', '6212345602'),
('99001122344', 'Prof. Sérgio Henrique Batista', 'sergio.batista@pucmineira.falso.com', 'Professor', '31999999940'),
('20304050617', 'Geraldo Magela Tavares', 'geraldo.tavares@pucmineira.falso.com', 'Funcionário', '31999999942'),
('70809101112', 'Sebastião Geraldo Coelho', 'sebastiao.coelho@pucmineira.falso.com', 'Funcionário', '31999999926'),
('60708091011', 'Maria Aparecida Oliveira', 'maria.aparecida@pucmineira.falso.com', 'Funcionário', '31999999925'),
('10203040516', 'Profa. Adriana Aparecida Neves', 'adriana.neves@pucmineira.falso.com', 'Professor', '31999999941'),
('66778899001', 'Prof. Carlos Eduardo Pinto', 'carlos.pinto@pucmineira.falso.com', 'Professor', '31999999916'),
('22334455667', 'Amanda Cardoso Teixeira', 'amanda.teixeira@siga.pucmineira.falso.com', 'Aluno', '31999999912');


-- Populacao da tabela RECEPTOR (100 registros)
INSERT INTO receptor (cpf_nis_cnpj, nome, endereco, qtd_dependentes, tipo_receptor) VALUES

(NULL, 'Beneficiário Anônimo (LGPD)', 'Não informado (LGPD)', 0, 'Anônimo'),

('11222333000101', 'Obra Social Comunidade Solidária - Barreiro', 'Rua Projetada Um, 110 - Vila Cemig, Belo Horizonte - MG, 30626-110', 45, 'Obra Social'),
('11222333000102', 'Creche Comunitária Sementes do Amanhã', 'Rua das Hortênsias, 240 - Lindeia, Belo Horizonte - MG, 30690-210', 60, 'Entidade Parceira'),
('11222333000103', 'Centro de Apoio Familiar Jardim Teresópolis', 'Rua dos Lírios Brancos, 315 - Jardim Teresópolis, Betim - MG, 32681-120', 70, 'Obra Social'),
('11222333000104', 'Casa de Acolhida Recanto da Paz', 'Rua Sol Nascente, 180 - Citrolândia, Betim - MG, 32641-450', 40, 'Entidade Parceira'),
('11222333000105', 'Instituto Comunitário Nova Contagem', 'Rua das Seringueiras, 505 - Nova Contagem, Contagem - MG, 32050-110', 85, 'Obra Social'),
('11222333000106', 'Núcleo Social Petrolândia Unida', 'Rua dos Canários, 290 - Petrolândia, Contagem - MG, 32072-340', 50, 'Entidade Parceira'),
('11222333000107', 'Associação Comunitária Cabana Solidária', 'Rua Bela Aurora, 412 - Cabana do Pai Tomás, Belo Horizonte - MG, 30512-330', 65, 'Obra Social'),
('11222333000108', 'Centro Social Dom Cabral e Região', 'Rua das Magnólias, 155 - Dom Cabral, Belo Horizonte - MG, 30535-620', 38, 'Entidade Parceira'),
('11222333000109', 'Obra Social Aglomerado da Serra', 'Travessa da Esperança, 95 - Serra, Belo Horizonte - MG, 30220-180', 80, 'Obra Social'),
('11222333000110', 'Casa de Apoio Morro das Pedras', 'Rua Horizonte Azul, 330 - Morro das Pedras, Belo Horizonte - MG, 30455-410', 55, 'Entidade Parceira'),
('11222333000111', 'Associação Beneficente Jardim Kennedy', 'Rua dos Eucaliptos, 470 - Jardim Kennedy, Poços de Caldas - MG, 37706-130', 62, 'Obra Social'),
('11222333000112', 'Lar Comunitário Vila Togni', 'Rua das Araucárias, 215 - Vila Togni, Poços de Caldas - MG, 37704-270', 44, 'Entidade Parceira'),
('11222333000113', 'Centro Comunitário São Gabriel', 'Rua Nova Aliança, 520 - São Gabriel, Belo Horizonte - MG, 31985-160', 75, 'Obra Social'),
('11222333000114', 'Obra Social Vale do Jequitinhonha - Serro', 'Rua das Pedras Altas, 130 - Praia, Serro - MG, 39150-000', 36, 'Obra Social'),

('10020030016', 'Maria das Graças Oliveira', 'Rua das Acácias Douradas, 142 - Vila Cemig, Belo Horizonte - MG, 30626-110', 4, 'Família'),
('10020030017', 'Geraldo Magela Ribeiro', 'Rua Canto dos Pássaros, 92 - Tirol, Belo Horizonte - MG, 30662-080', 3, 'Família'),
('10020030018', 'Adriana Cristina Martins', 'Rua das Flores Silvestres, 278 - Lindeia, Belo Horizonte - MG, 30690-210', 5, 'Família'),
('10020030019', 'Carlos Alberto Barbosa', 'Rua Vale Verde, 154 - Milionários, Belo Horizonte - MG, 30620-340', 2, 'Família'),
('10020030020', 'Diego Antônio Freitas', 'Rua Serra Negra, 169 - Barreiro, Belo Horizonte - MG, 30640-080', 5, 'Família'),
('10020030021', 'Jéssica Maria Borges', 'Rua Água Limpa, 408 - Bonsucesso, Belo Horizonte - MG, 30622-210', 3, 'Família'),
('10020030022', 'Lucas Gabriel Machado', 'Rua dos Ipês Roxos, 571 - Diamante, Belo Horizonte - MG, 30660-010', 2, 'Família'),
('10020030023', 'Gabriela Santos Ramos', 'Rua Boa Esperança, 226 - Teixeira Dias, Belo Horizonte - MG, 30644-120', 4, 'Família'),
('10020030024', 'Pedro Henrique Vieira', 'Rua Monte Alegre, 384 - Araguaia, Belo Horizonte - MG, 30620-470', 3, 'Família'),
('10020030025', 'Mariana Costa Duarte', 'Rua das Violetas Azuis, 812 - Cardoso, Belo Horizonte - MG, 30626-220', 1, 'Família'),
('10020030026', 'Sebastião Gomes da Silva', 'Rua Nova Aurora, 195 - Olaria, Belo Horizonte - MG, 30620-150', 4, 'Família'),
('10020030027', 'Tereza Cristina Almeida', 'Rua Caminho Novo, 310 - Santa Helena, Belo Horizonte - MG, 30642-090', 2, 'Família'),

('10020030028', 'Sandra Regina Carvalho', 'Rua das Oliveiras, 331 - Jardim Teresópolis, Betim - MG, 32681-120', 4, 'Família'),
('10020030029', 'Paulo César Nascimento', 'Rua Rio Claro, 712 - Citrolândia, Betim - MG, 32641-450', 3, 'Família'),
('10020030030', 'Rosângela Aparecida Dias', 'Rua das Palmeiras Reais, 45 - Alterosas, Betim - MG, 32673-200', 6, 'Família'),
('10020030031', 'João Batista Mendes', 'Rua Serra Dourada, 890 - Imbiruçu, Betim - MG, 32685-310', 1, 'Família'),
('10020030032', 'Márcia Regina Teixeira', 'Rua Jardim Florido, 128 - Vila Recreio, Betim - MG, 32606-190', 3, 'Família'),
('10020030033', 'Edson Luiz Monteiro', 'Rua Vista Alegre, 504 - Petrovale, Betim - MG, 32649-070', 4, 'Família'),
('10020030034', 'Bruna Rafaela Tavares', 'Rua dos Girassóis Amarelos, 360 - Niterói, Betim - MG, 32672-040', 2, 'Família'),
('10020030035', 'Valdir Antônio Pereira', 'Rua Bela Vista, 214 - Angola, Betim - MG, 32604-130', 3, 'Família'),
('10020030036', 'Célia Maria dos Santos', 'Rua Estrela Dalva, 488 - Bueno Franco, Betim - MG, 32605-240', 5, 'Família'),
('10020030037', 'Roberto Alves Ferreira', 'Rua das Bromélias, 173 - Espírito Santo, Betim - MG, 32671-180', 2, 'Família'),
('10020030038', 'Elaine Cristina Souza', 'Rua Primavera Nova, 602 - Jardim Brasília, Betim - MG, 32671-310', 4, 'Família'),

('10020030039', 'Cláudia Ferreira Cardoso', 'Rua da Harmonia, 67 - Industrial, Contagem - MG, 32223-150', 2, 'Família'),
('10020030040', 'Roberto Carlos Araújo', 'Rua Horizonte Verde, 940 - Ressaca, Contagem - MG, 32110-280', 5, 'Família'),
('10020030041', 'Eliane Souza Rocha', 'Rua dos Cravos Vermelhos, 211 - Petrolândia, Contagem - MG, 32072-340', 3, 'Família'),
('10020030042', 'Valdir José de Almeida', 'Rua Santa Clara, 389 - Nova Contagem, Contagem - MG, 32050-110', 2, 'Família'),
('10020030043', 'Sônia Maria Pinto', 'Rua das Acácias Brancas, 175 - Eldorado, Contagem - MG, 32315-090', 4, 'Família'),
('10020030044', 'Marcos Vinícius Correia', 'Rua das Violetas Silvestres, 62 - Água Branca, Contagem - MG, 32371-220', 1, 'Família'),
('10020030045', 'Felipe Augusto Silveira', 'Rua dos Trabalhadores, 195 - Santa Cruz Industrial, Contagem - MG, 32340-170', 4, 'Família'),
('10020030046', 'Raimunda Nonata Lima', 'Rua Bela Manhã, 340 - Cinco, Contagem - MG, 32010-050', 3, 'Família'),
('10020030047', 'José Geraldo Martins', 'Rua dos Jatobás, 512 - Riacho das Pedras, Contagem - MG, 32265-190', 2, 'Família'),
('10020030048', 'Patrícia Helena Gomes', 'Rua Lagoa Azul, 284 - Tropical, Contagem - MG, 32070-140', 5, 'Família'),
('10020030049', 'Antônio Carlos Rodrigues', 'Rua Campo Belo, 419 - Sapucaias, Contagem - MG, 32071-260', 3, 'Família'),

('10020030050', 'Antônio Marcos Pereira', 'Rua Santa Clara do Monte, 510 - Cabana do Pai Tomás, Belo Horizonte - MG, 30512-330', 5, 'Família'),
('10020030051', 'Terezinha de Jesus Gomes', 'Rua Dom Bosco Savio, 405 - Padre Eustáquio, Belo Horizonte - MG, 30720-380', 0, 'Família'),
('10020030052', 'Flávio Henrique Lima', 'Rua Campos Verdes, 419 - Gameleira, Belo Horizonte - MG, 30510-210', 1, 'Família'),
('10020030053', 'Natália Gomes Oliveira', 'Rua Boa Ventura, 705 - Nova Gameleira, Belo Horizonte - MG, 30510-010', 4, 'Família'),
('10020030054', 'Leonardo Silva Martins', 'Rua das Camélias, 470 - Coração Eucarístico, Belo Horizonte - MG, 30535-420', 5, 'Família'),
('10020030055', 'Carolina Andrade Dias', 'Rua Monte Sião, 185 - Dom Cabral, Belo Horizonte - MG, 30535-620', 3, 'Família'),
('10020030056', 'Henrique César Barbosa', 'Rua Serra do Cipó, 540 - Minas Brasil, Belo Horizonte - MG, 30730-440', 2, 'Família'),
('10020030057', 'Amanda Ferreira Nascimento', 'Rua das Dálias, 317 - Carlos Prates, Belo Horizonte - MG, 30710-560', 4, 'Família'),
('10020030058', 'Vinícius Souza Teixeira', 'Rua Sol Poente, 689 - Caiçara, Belo Horizonte - MG, 30770-060', 1, 'Família'),
('10020030059', 'Simone Alves Moreira', 'Rua das Orquídeas, 230 - Califórnia, Belo Horizonte - MG, 30855-120', 3, 'Família'),
('10020030060', 'Rodrigo Batista Rocha', 'Rua Vale do Sol, 415 - João Pinheiro, Belo Horizonte - MG, 30530-280', 4, 'Família'),
('10020030061', 'Luciana Ferreira Costa', 'Rua Pedra Branca, 128 - Glória, Belo Horizonte - MG, 30830-310', 2, 'Família'),
('10020030062', 'Marcelo Dias Carvalho', 'Rua das Palmeiras Altas, 362 - Alípio de Melo, Belo Horizonte - MG, 30840-190', 3, 'Família'),

('10020030063', 'José Carlos Ferreira da Silva', 'Rua São Vicente Ferrer, 88 - Conjunto Taquaril, Belo Horizonte - MG, 30290-240', 3, 'Família'),
('10020030064', 'Ana Paula Souza Santos', 'Rua Bela Vista do Alto, 315 - Alto Vera Cruz, Belo Horizonte - MG, 30285-090', 2, 'Família'),
('10020030065', 'Francisca das Chagas Lima', 'Rua Pedra Azul, 74 - Morro das Pedras, Belo Horizonte - MG, 30455-410', 3, 'Família'),
('10020030066', 'Raimundo Nonato Costa', 'Rua Nova Esperança, 209 - Serra, Belo Horizonte - MG, 30220-180', 1, 'Família'),
('10020030067', 'Aline Cristina Ribeiro', 'Rua Serra da Piedade, 275 - Cruzeiro, Belo Horizonte - MG, 30310-080', 3, 'Família'),
('10020030068', 'Sabrina Helena Lopes', 'Rua Vila Nova, 204 - Santa Lúcia, Belo Horizonte - MG, 30360-350', 3, 'Família'),
('10020030069', 'Gustavo Henrique Alves', 'Rua dos Bandeirantes Novos, 621 - Prado, Belo Horizonte - MG, 30411-130', 4, 'Família'),
('10020030070', 'Bianca Cristina Rocha', 'Rua Cristal, 294 - Calafate, Belo Horizonte - MG, 30411-090', 2, 'Família'),
('10020030071', 'Rafael Henrique Coelho', 'Rua das Águas Claras, 93 - Barro Preto, Belo Horizonte - MG, 30170-040', 2, 'Família'),
('10020030072', 'Camila Fernanda Matos', 'Rua Monte Verde, 340 - Santo Agostinho, Belo Horizonte - MG, 30180-090', 3, 'Família'),
('10020030073', 'Priscila Alves Guimarães', 'Rua Jardim Secreto, 162 - Funcionários, Belo Horizonte - MG, 30170-090', 2, 'Família'),
('10020030074', 'Daniela Souza Neves', 'Rua das Laranjeiras, 311 - Carmo, Belo Horizonte - MG, 30310-330', 2, 'Família'),

('10020030075', 'Lúcia Helena Rodrigues', 'Rua Primavera das Flores, 630 - Ribeiro de Abreu, Belo Horizonte - MG, 31872-050', 4, 'Família'),
('10020030076', 'Sebastião Alves Moreira', 'Rua dos Ipês Amarelos, 119 - Jardim Felicidade, Belo Horizonte - MG, 31742-290', 2, 'Família'),
('10020030077', 'Marlene dos Santos Silva', 'Rua São Geraldo Majela, 412 - São Gabriel, Belo Horizonte - MG, 31985-160', 5, 'Família'),
('10020030078', 'Reginaldo Pereira Lopes', 'Rua Rio Doce, 730 - Primeiro de Maio, Belo Horizonte - MG, 31810-250', 2, 'Família'),
('10020030079', 'Simone Cristina Azevedo', 'Rua dos Girassóis do Campo, 165 - Novo Aarão Reis, Belo Horizonte - MG, 31842-090', 3, 'Família'),
('10020030080', 'Fábio Júnior da Costa', 'Rua das Margaridas Brancas, 529 - Providência, Belo Horizonte - MG, 31814-310', 4, 'Família'),
('10020030081', 'Denise Aparecida Castro', 'Rua das Acácias Negras, 502 - Tupi, Belo Horizonte - MG, 31844-210', 1, 'Família'),
('10020030082', 'Ronaldo César Faria', 'Rua Serra Azul, 219 - Lajedo, Belo Horizonte - MG, 31846-050', 3, 'Família'),
('10020030083', 'Silvia Helena Pacheco', 'Rua dos Bem-Te-Vis, 745 - Guarani, Belo Horizonte - MG, 31814-420', 4, 'Família'),
('10020030084', 'Leandro Augusto Dias', 'Rua Bela Colina, 134 - Aarão Reis, Belo Horizonte - MG, 31814-190', 2, 'Família'),
('10020030085', 'Mônica Cristina Peixoto', 'Rua Vista Linda, 368 - Belmonte, Belo Horizonte - MG, 31950-280', 3, 'Família'),
('10020030086', 'Wagner Luiz Siqueira', 'Rua Caminho das Águas, 91 - Nazaré, Belo Horizonte - MG, 31990-120', 5, 'Família'),

('10020030087', 'Neuza Aparecida Freitas', 'Rua Serra da Mantiqueira, 480 - Jardim Kennedy, Poços de Caldas - MG, 37706-130', 3, 'Família'),
('10020030088', 'Benedito Antônio Borges', 'Rua das Cascatas, 193 - Vila Togni, Poços de Caldas - MG, 37704-270', 2, 'Família'),
('10020030089', 'Luciana Helena Machado', 'Rua Vale das Fontes, 815 - Conjunto Habitacional, Poços de Caldas - MG, 37706-310', 4, 'Família'),
('10020030090', 'José Maria da Conceição', 'Rua dos Pinheiros Altos, 54 - Parque Pinheiros, Poços de Caldas - MG, 37706-080', 0, 'Família'),
('10020030091', 'Aparecida de Fátima Ramos', 'Rua Nova Esperança do Sul, 302 - Jardim Esperança, Poços de Caldas - MG, 37706-420', 3, 'Família'),
('10020030092', 'Antônio Carlos Magalhães', 'Rua Águas Minerais, 219 - Country Club, Poços de Caldas - MG, 37714-640', 2, 'Família'),
('10020030093', 'Helena Maria de Lourdes', 'Rua Pedra Balão, 410 - Bortolan, Poços de Caldas - MG, 37704-390', 4, 'Família'),
('10020030094', 'Francisco das Chagas Neto', 'Rua Fonte dos Amores, 165 - Jardim Quisisana, Poços de Caldas - MG, 37701-210', 3, 'Família'),

('10020030095', 'Vicente de Paula Vieira', 'Rua das Pedras Lavradas, 118 - Centro, Serro - MG, 39150-000', 2, 'Família'),
('10020030096', 'Conceição Aparecida Duarte', 'Rua Córrego Claro, 245 - Praia, Serro - MG, 39150-000', 4, 'Família'),
('10020030097', 'Joaquim Ferreira Neto', 'Rua Alto da Serra, 89 - Gambá, Serro - MG, 39150-000', 3, 'Família'),
('10020030098', 'Willian César Cardoso', 'Rua das Jabuticabeiras, 148 - Chácara, Serro - MG, 39150-000', 3, 'Família'),
('10020030099', 'Maria Aparecida Pimenta', 'Rua Pico do Itambé, 312 - Cidade Nova, Serro - MG, 39150-000', 5, 'Família'),
('10020030100', 'José Raimundo Queiroz', 'Rua Cachoeira do Tempo, 76 - Rosário, Serro - MG, 39150-000', 2, 'Família');


-- Populacao da tabela CATEGORIA_ITEM (80 registros)
INSERT INTO categoria_item (descricao) VALUES
('Arroz Branco e Parboilizado'),
('Arroz Integral e Grãos Especiais'),
('Feijão Carioca e Preto'),
('Feijão Fradinho, Bolinha e Jalo'),
('Outras Leguminosas (Lentilha e Ervilha)'),
('Macarrão Espaguete e Talharim'),
('Macarrão Parafuso, Penne e Ave Maria'),
('Macarrão Instantâneo'),
('Massas Secas para Lasanha e Canelone'),
('Farinha de Trigo Tradicional e com Fermento'),
('Farinha de Mandioca e Farofa Pronta'),
('Fubá e Farinha de Milho Flocada'),
('Amido de Milho, Polvilho e Goma de Tapioca'),
('Farinha de Rosca e Misturas para Empanar'),
('Óleo de Soja, Milho e Girassol'),
('Azeite de Oliva e Óleos Compostos'),
('Açúcar Cristal e Refinado'),
('Açúcar Mascavo, Demerara e Adoçantes'),
('Café Torrado e Moído'),
('Café Solúvel e Bebidas Lácteas em Pó'),
('Achocolatado e Cacau em Pó'),
('Chás em Sachê e Erva-Mate'),
('Leite em Pó Integral e Desnatado'),
('Leite Esterilizado Longa Vida'),
('Bebidas Vegetais Esterilizadas (Aveia e Arroz)'),
('Leite Condensado e Creme de Leite Esterilizados'),
('Peixes em Conserva (Sardinha e Atum)'),
('Carnes e Embutidos em Conserva'),
('Milho Verde e Ervilha em Conserva'),
('Seleta de Legumes e Palmito em Conserva'),
('Azeitonas, Pepinos e Hortaliças em Conserva'),
('Pratos Prontos e Feijoada Enlatados'),
('Molho de Tomate Pronto'),
('Extrato e Polpa de Tomate Concentrados'),
('Condimentos Cremosos (Maionese e Ketchup)'),
('Molhos Líquidos (Soja, Inglês e Pimenta)'),
('Sal Refinado, Sal Grosso e Sal Marinho'),
('Vinagre de Álcool, Maçã e Vinho'),
('Temperos Secos, Especiarias e Ervas Desidratadas'),
('Caldos Desidratados e Temperos Prontos'),
('Biscoitos Salgados e Água e Sal'),
('Biscoitos Doces Simples (Maisena, Maria e Leite)'),
('Biscoitos Recheados e Folhados'),
('Rosquinhas, Sequilhos e Biscoitos de Polvilho'),
('Torradas Embaladas e Pães Industrializados'),
('Aveia em Flocos, Farelo e Farinha de Aveia'),
('Granola, Cereais Matinais e Linhaça'),
('Chia, Quinoa e Sementes Embaladas'),
('Cereais e Farinhas Lácteas Infantis'),
('Fórmulas Infantis em Pó (0 a 12 meses)'),
('Compostos Lácteos Infantis (Acima de 1 ano)'),
('Alimentos Infantis e Purês Industrializados'),
('Suplementos Alimentares Adulto e Idoso em Pó'),
('Doces em Pasta e Corte (Goiabada e Doce de Leite)'),
('Geleias de Frutas e Mel Puro'),
('Doces de Amendoim (Paçoca e Pé de Moleque)'),
('Panetones Tradicionais de Frutas'),
('Panetones de Chocolate e Trufados'),
('Frutas Cristalizadas, Uvas-Passas e Ameixas Secas'),
('Castanhas, Nozes e Amendoim Torrado Embalado'),
('Frutas em Calda Enlatadas (Pêssego e Figo)'),
('Sucos Concentrados e Néctares Esterilizados'),
('Refrescos em Pó'),
('Água Mineral sem Gás e com Gás'),
('Água de Coco Esterilizada'),
('Sopas Instantâneas e Cremes Desidratados'),
('Misturas Prontas para Bolo'),
('Sobremesas em Pó (Gelatinas, Pudins e Flans)'),
('Fermento Químico e Biológico Seco'),
('Coco Ralado e Leite de Coco'),
('Milho para Pipoca e Milho para Canjica'),
('Proteína Texturizada de Soja'),
('Batata Palha e Salgadinhos de Milho Embalados'),
('Barras de Cereais e Barras de Frutas'),
('Chocolates em Barra e Bombons'),
('Alimentos Sem Glúten (Celíacos)'),
('Alimentos Zero Lactose'),
('Alimentos Diet e Zero Açúcar (Diabéticos)'),
('Cesta Básica Padrão (Kit Fechado)'),
('Cesta Natalina Completa (Kit Fechado)');


-- Populacao da tabela ITEM (150 registros)
INSERT INTO item (id_categoria, descricao) VALUES
((SELECT id FROM categoria_item WHERE descricao = 'Arroz Branco e Parboilizado' LIMIT 1), 'Arroz Branco Tipo 1 - Pacote 5kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Arroz Branco e Parboilizado' LIMIT 1), 'Arroz Branco Tipo 1 - Pacote 2kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Arroz Branco e Parboilizado' LIMIT 1), 'Arroz Branco Tipo 1 - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Arroz Branco e Parboilizado' LIMIT 1), 'Arroz Parboilizado Tipo 1 - Pacote 5kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Arroz Integral e Grãos Especiais' LIMIT 1), 'Arroz Integral Tipo 1 - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Arroz Integral e Grãos Especiais' LIMIT 1), 'Arroz Arbóreo para Risoto - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Arroz Integral e Grãos Especiais' LIMIT 1), 'Arroz Negro Integral - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Feijão Carioca e Preto' LIMIT 1), 'Feijão Carioca Tipo 1 - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Feijão Carioca e Preto' LIMIT 1), 'Feijão Carioca Tipo 1 - Pacote 2kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Feijão Carioca e Preto' LIMIT 1), 'Feijão Preto Tipo 1 - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Feijão Carioca e Preto' LIMIT 1), 'Feijão Preto Tipo 1 - Pacote 2kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Feijão Fradinho, Bolinha e Jalo' LIMIT 1), 'Feijão Fradinho - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Feijão Fradinho, Bolinha e Jalo' LIMIT 1), 'Feijão Bolinha - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Feijão Fradinho, Bolinha e Jalo' LIMIT 1), 'Feijão Jalo - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Outras Leguminosas (Lentilha e Ervilha)' LIMIT 1), 'Lentilha Seca - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Outras Leguminosas (Lentilha e Ervilha)' LIMIT 1), 'Grão-de-Bico Seco - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Outras Leguminosas (Lentilha e Ervilha)' LIMIT 1), 'Ervilha Seca Partida - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Macarrão Espaguete e Talharim' LIMIT 1), 'Macarrão Espaguete com Ovos - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Macarrão Espaguete e Talharim' LIMIT 1), 'Macarrão Espaguete de Sêmola - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Macarrão Espaguete e Talharim' LIMIT 1), 'Macarrão Talharim Ninho - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Macarrão Parafuso, Penne e Ave Maria' LIMIT 1), 'Macarrão Parafuso (Fusilli) - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Macarrão Parafuso, Penne e Ave Maria' LIMIT 1), 'Macarrão Penne Rigate - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Macarrão Parafuso, Penne e Ave Maria' LIMIT 1), 'Macarrão Ave Maria para Sopa - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Macarrão Instantâneo' LIMIT 1), 'Macarrão Instantâneo Sabor Galinha - Pacote 85g'),
((SELECT id FROM categoria_item WHERE descricao = 'Macarrão Instantâneo' LIMIT 1), 'Macarrão Instantâneo Sabor Carne - Pacote 85g'),
((SELECT id FROM categoria_item WHERE descricao = 'Massas Secas para Lasanha e Canelone' LIMIT 1), 'Massa Seca Direto ao Forno para Lasanha - Caixa 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Massas Secas para Lasanha e Canelone' LIMIT 1), 'Massa Seca para Canelone - Caixa 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Farinha de Trigo Tradicional e com Fermento' LIMIT 1), 'Farinha de Trigo Tradicional Tipo 1 - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Farinha de Trigo Tradicional e com Fermento' LIMIT 1), 'Farinha de Trigo com Fermento - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Farinha de Mandioca e Farofa Pronta' LIMIT 1), 'Farinha de Mandioca Torrada - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Farinha de Mandioca e Farofa Pronta' LIMIT 1), 'Farinha de Mandioca Branca Fina - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Farinha de Mandioca e Farofa Pronta' LIMIT 1), 'Farofa de Mandioca Temperada Pronta - Pacote 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Fubá e Farinha de Milho Flocada' LIMIT 1), 'Fubá de Milho Mimoso - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Fubá e Farinha de Milho Flocada' LIMIT 1), 'Farinha de Milho Flocada (Flocão) - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Amido de Milho, Polvilho e Goma de Tapioca' LIMIT 1), 'Amido de Milho - Caixa 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Amido de Milho, Polvilho e Goma de Tapioca' LIMIT 1), 'Polvilho Azedo - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Amido de Milho, Polvilho e Goma de Tapioca' LIMIT 1), 'Goma de Tapioca Hidratada - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Farinha de Rosca e Misturas para Empanar' LIMIT 1), 'Farinha de Rosca Tradicional - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Óleo de Soja, Milho e Girassol' LIMIT 1), 'Óleo de Soja Refinado - Garrafa PET 900ml'),
((SELECT id FROM categoria_item WHERE descricao = 'Óleo de Soja, Milho e Girassol' LIMIT 1), 'Óleo de Milho Refinado - Garrafa PET 900ml'),
((SELECT id FROM categoria_item WHERE descricao = 'Óleo de Soja, Milho e Girassol' LIMIT 1), 'Óleo de Girassol Refinado - Garrafa PET 900ml'),
((SELECT id FROM categoria_item WHERE descricao = 'Azeite de Oliva e Óleos Compostos' LIMIT 1), 'Azeite de Oliva Extra Virgem - Vidro 500ml'),
((SELECT id FROM categoria_item WHERE descricao = 'Azeite de Oliva e Óleos Compostos' LIMIT 1), 'Óleo Composto de Soja e Oliva - Lata 500ml'),
((SELECT id FROM categoria_item WHERE descricao = 'Açúcar Cristal e Refinado' LIMIT 1), 'Açúcar Cristal Especial - Pacote 5kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Açúcar Cristal e Refinado' LIMIT 1), 'Açúcar Cristal Especial - Pacote 2kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Açúcar Cristal e Refinado' LIMIT 1), 'Açúcar Refinado Branco - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Açúcar Mascavo, Demerara e Adoçantes' LIMIT 1), 'Açúcar Demerara - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Açúcar Mascavo, Demerara e Adoçantes' LIMIT 1), 'Açúcar Mascavo Integral - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Açúcar Mascavo, Demerara e Adoçantes' LIMIT 1), 'Adoçante Líquido Dietético - Frasco 100ml'),
((SELECT id FROM categoria_item WHERE descricao = 'Café Torrado e Moído' LIMIT 1), 'Café Torrado e Moído Tradicional - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Café Torrado e Moído' LIMIT 1), 'Café Torrado e Moído Extra Forte - Pacote 250g'),
((SELECT id FROM categoria_item WHERE descricao = 'Café Solúvel e Bebidas Lácteas em Pó' LIMIT 1), 'Café Solúvel Granulado - Vidro 100g'),
((SELECT id FROM categoria_item WHERE descricao = 'Café Solúvel e Bebidas Lácteas em Pó' LIMIT 1), 'Mistura para Cappuccino Tradicional em Pó - Pote 200g'),
((SELECT id FROM categoria_item WHERE descricao = 'Achocolatado e Cacau em Pó' LIMIT 1), 'Achocolatado em Pó - Pacote 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Achocolatado e Cacau em Pó' LIMIT 1), 'Cacau em Pó 50% - Caixa 200g'),
((SELECT id FROM categoria_item WHERE descricao = 'Chás em Sachê e Erva-Mate' LIMIT 1), 'Chá de Camomila em Sachês - Caixa com 15 unidades'),
((SELECT id FROM categoria_item WHERE descricao = 'Chás em Sachê e Erva-Mate' LIMIT 1), 'Chá Mate Tostado a Granel - Caixa 250g'),
((SELECT id FROM categoria_item WHERE descricao = 'Leite em Pó Integral e Desnatado' LIMIT 1), 'Leite em Pó Integral Instantâneo - Pacote 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Leite em Pó Integral e Desnatado' LIMIT 1), 'Leite em Pó Desnatado - Lata 300g'),
((SELECT id FROM categoria_item WHERE descricao = 'Leite Esterilizado Longa Vida' LIMIT 1), 'Leite UHT Integral - Caixa 1 Litro'),
((SELECT id FROM categoria_item WHERE descricao = 'Leite Esterilizado Longa Vida' LIMIT 1), 'Leite UHT Semidesnatado - Caixa 1 Litro'),
((SELECT id FROM categoria_item WHERE descricao = 'Leite Esterilizado Longa Vida' LIMIT 1), 'Leite UHT Desnatado - Caixa 1 Litro'),
((SELECT id FROM categoria_item WHERE descricao = 'Bebidas Vegetais Esterilizadas (Aveia e Arroz)' LIMIT 1), 'Bebida Vegetal de Soja Original - Caixa 1 Litro'),
((SELECT id FROM categoria_item WHERE descricao = 'Leite Condensado e Creme de Leite Esterilizados' LIMIT 1), 'Leite Condensado Integral - Caixa 395g'),
((SELECT id FROM categoria_item WHERE descricao = 'Leite Condensado e Creme de Leite Esterilizados' LIMIT 1), 'Creme de Leite UHT - Caixa 200g'),
((SELECT id FROM categoria_item WHERE descricao = 'Peixes em Conserva (Sardinha e Atum)' LIMIT 1), 'Sardinha em Óleo Comestível - Lata 125g'),
((SELECT id FROM categoria_item WHERE descricao = 'Peixes em Conserva (Sardinha e Atum)' LIMIT 1), 'Sardinha ao Molho de Tomate - Lata 125g'),
((SELECT id FROM categoria_item WHERE descricao = 'Peixes em Conserva (Sardinha e Atum)' LIMIT 1), 'Atum Sólido ao Natural - Lata 170g'),
((SELECT id FROM categoria_item WHERE descricao = 'Peixes em Conserva (Sardinha e Atum)' LIMIT 1), 'Atum Ralado em Óleo Comestível - Lata 170g'),
((SELECT id FROM categoria_item WHERE descricao = 'Carnes e Embutidos em Conserva' LIMIT 1), 'Carne Bovina em Conserva (Fiambre) - Lata 320g'),
((SELECT id FROM categoria_item WHERE descricao = 'Carnes e Embutidos em Conserva' LIMIT 1), 'Salsicha Tradicional em Conserva - Lata 180g'),
((SELECT id FROM categoria_item WHERE descricao = 'Milho Verde e Ervilha em Conserva' LIMIT 1), 'Milho Verde em Conserva - Lata 170g'),
((SELECT id FROM categoria_item WHERE descricao = 'Milho Verde e Ervilha em Conserva' LIMIT 1), 'Ervilha em Conserva - Lata 170g'),
((SELECT id FROM categoria_item WHERE descricao = 'Milho Verde e Ervilha em Conserva' LIMIT 1), 'Dueto Milho Verde e Ervilha em Conserva - Lata 170g'),
((SELECT id FROM categoria_item WHERE descricao = 'Seleta de Legumes e Palmito em Conserva' LIMIT 1), 'Seleta de Legumes em Conserva - Lata 170g'),
((SELECT id FROM categoria_item WHERE descricao = 'Seleta de Legumes e Palmito em Conserva' LIMIT 1), 'Palmito Pupunha em Rodelas - Vidro 300g'),
((SELECT id FROM categoria_item WHERE descricao = 'Azeitonas, Pepinos e Hortaliças em Conserva' LIMIT 1), 'Azeitona Verde com Caroço - Sachê 120g'),
((SELECT id FROM categoria_item WHERE descricao = 'Pratos Prontos e Feijoada Enlatados' LIMIT 1), 'Feijoada Pronta Enlatada - Lata 830g'),
((SELECT id FROM categoria_item WHERE descricao = 'Molho de Tomate Pronto' LIMIT 1), 'Molho de Tomate Tradicional - Sachê 300g'),
((SELECT id FROM categoria_item WHERE descricao = 'Molho de Tomate Pronto' LIMIT 1), 'Molho de Tomate Manjericão - Sachê 300g'),
((SELECT id FROM categoria_item WHERE descricao = 'Extrato e Polpa de Tomate Concentrados' LIMIT 1), 'Extrato de Tomate Concentrado - Lata 340g'),
((SELECT id FROM categoria_item WHERE descricao = 'Extrato e Polpa de Tomate Concentrados' LIMIT 1), 'Polpa de Tomate Peneirada - Caixa 520g'),
((SELECT id FROM categoria_item WHERE descricao = 'Condimentos Cremosos (Maionese e Ketchup)' LIMIT 1), 'Maionese Tradicional - Sachê 200g'),
((SELECT id FROM categoria_item WHERE descricao = 'Condimentos Cremosos (Maionese e Ketchup)' LIMIT 1), 'Ketchup Tradicional - Frasco 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Molhos Líquidos (Soja, Inglês e Pimenta)' LIMIT 1), 'Molho de Soja (Shoyu) Tradicional - Frasco 150ml'),
((SELECT id FROM categoria_item WHERE descricao = 'Sal Refinado, Sal Grosso e Sal Marinho' LIMIT 1), 'Sal Refinado Iodado - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Sal Refinado, Sal Grosso e Sal Marinho' LIMIT 1), 'Sal Grosso Churrasco Iodado - Pacote 1kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Vinagre de Álcool, Maçã e Vinho' LIMIT 1), 'Vinagre de Álcool Colorido - Garrafa 750ml'),
((SELECT id FROM categoria_item WHERE descricao = 'Vinagre de Álcool, Maçã e Vinho' LIMIT 1), 'Vinagre de Maçã - Garrafa 750ml'),
((SELECT id FROM categoria_item WHERE descricao = 'Temperos Secos, Especiarias e Ervas Desidratadas' LIMIT 1), 'Colorau (Urucum) Moído - Pacote 100g'),
((SELECT id FROM categoria_item WHERE descricao = 'Temperos Secos, Especiarias e Ervas Desidratadas' LIMIT 1), 'Orégano Desidratado - Pacote 50g'),
((SELECT id FROM categoria_item WHERE descricao = 'Caldos Desidratados e Temperos Prontos' LIMIT 1), 'Caldo de Galinha em Tabletes - Caixa com 6 cubos (57g)'),
((SELECT id FROM categoria_item WHERE descricao = 'Caldos Desidratados e Temperos Prontos' LIMIT 1), 'Tempero Completo Alho e Sal - Pote 300g'),
((SELECT id FROM categoria_item WHERE descricao = 'Biscoitos Salgados e Água e Sal' LIMIT 1), 'Biscoito Água e Sal Tradicional - Pacote 350g'),
((SELECT id FROM categoria_item WHERE descricao = 'Biscoitos Salgados e Água e Sal' LIMIT 1), 'Biscoito Salgado Integral - Pacote 350g'),
((SELECT id FROM categoria_item WHERE descricao = 'Biscoitos Doces Simples (Maisena, Maria e Leite)' LIMIT 1), 'Biscoito Maisena Tradicional - Pacote 350g'),
((SELECT id FROM categoria_item WHERE descricao = 'Biscoitos Doces Simples (Maisena, Maria e Leite)' LIMIT 1), 'Biscoito Tipo Maria - Pacote 350g'),
((SELECT id FROM categoria_item WHERE descricao = 'Biscoitos Recheados e Folhados' LIMIT 1), 'Biscoito Recheado Sabor Chocolate - Pacote 130g'),
((SELECT id FROM categoria_item WHERE descricao = 'Rosquinhas, Sequilhos e Biscoitos de Polvilho' LIMIT 1), 'Rosquinha Doce de Coco - Pacote 300g'),
((SELECT id FROM categoria_item WHERE descricao = 'Rosquinhas, Sequilhos e Biscoitos de Polvilho' LIMIT 1), 'Biscoito de Polvilho Tradicional - Pacote 100g'),
((SELECT id FROM categoria_item WHERE descricao = 'Torradas Embaladas e Pães Industrializados' LIMIT 1), 'Torrada Tradicional Levemente Salgada - Pacote 142g'),
((SELECT id FROM categoria_item WHERE descricao = 'Aveia em Flocos, Farelo e Farinha de Aveia' LIMIT 1), 'Aveia em Flocos Finos - Caixa 165g'),
((SELECT id FROM categoria_item WHERE descricao = 'Aveia em Flocos, Farelo e Farinha de Aveia' LIMIT 1), 'Farelo de Aveia - Caixa 165g'),
((SELECT id FROM categoria_item WHERE descricao = 'Granola, Cereais Matinais e Linhaça' LIMIT 1), 'Granola Tradicional com Castanhas e Passas - Pacote 250g'),
((SELECT id FROM categoria_item WHERE descricao = 'Chia, Quinoa e Sementes Embaladas' LIMIT 1), 'Semente de Chia em Grãos - Pacote 200g'),
((SELECT id FROM categoria_item WHERE descricao = 'Cereais e Farinhas Lácteas Infantis' LIMIT 1), 'Cereal Infantil de Arroz e Aveia - Lata 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Cereais e Farinhas Lácteas Infantis' LIMIT 1), 'Farinha Láctea Tradicional - Pacote 210g'),
((SELECT id FROM categoria_item WHERE descricao = 'Fórmulas Infantis em Pó (0 a 12 meses)' LIMIT 1), 'Fórmula Infantil de Partida (0 a 6 meses) - Lata 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Fórmulas Infantis em Pó (0 a 12 meses)' LIMIT 1), 'Fórmula Infantil de Seguimento (6 a 12 meses) - Lata 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Compostos Lácteos Infantis (Acima de 1 ano)' LIMIT 1), 'Composto Lácteo com Vitaminas e Ferro - Lata 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Alimentos Infantis e Purês Industrializados' LIMIT 1), 'Purê Infantil de Maçã e Banana - Pote 115g'),
((SELECT id FROM categoria_item WHERE descricao = 'Suplementos Alimentares Adulto e Idoso em Pó' LIMIT 1), 'Suplemento Nutricional Adulto Sabor Baunilha - Lata 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Doces em Pasta e Corte (Goiabada e Doce de Leite)' LIMIT 1), 'Goiabada Cascão em Barra - Pacote 300g'),
((SELECT id FROM categoria_item WHERE descricao = 'Doces em Pasta e Corte (Goiabada e Doce de Leite)' LIMIT 1), 'Doce de Leite Pastoso Tradicional - Pote 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Geleias de Frutas e Mel Puro' LIMIT 1), 'Geleia de Morango - Vidro 230g'),
((SELECT id FROM categoria_item WHERE descricao = 'Doces de Amendoim (Paçoca e Pé de Moleque)' LIMIT 1), 'Paçoca de Amendoim Rolha - Pote 200g'),
((SELECT id FROM categoria_item WHERE descricao = 'Panetones Tradicionais de Frutas' LIMIT 1), 'Panetone Tradicional com Frutas Cristalizadas - Caixa 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Panetones Tradicionais de Frutas' LIMIT 1), 'Panetone Tradicional com Frutas - Caixa 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Panetones de Chocolate e Trufados' LIMIT 1), 'Panetone com Gotas de Chocolate - Caixa 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Panetones de Chocolate e Trufados' LIMIT 1), 'Panetone Recheado Trufado - Caixa 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Frutas Cristalizadas, Uvas-Passas e Ameixas Secas' LIMIT 1), 'Uva-Passa Preta sem Semente - Pacote 200g'),
((SELECT id FROM categoria_item WHERE descricao = 'Frutas Cristalizadas, Uvas-Passas e Ameixas Secas' LIMIT 1), 'Ameixa Seca sem Caroço - Pacote 150g'),
((SELECT id FROM categoria_item WHERE descricao = 'Castanhas, Nozes e Amendoim Torrado Embalado' LIMIT 1), 'Amendoim Torrado e Salgado sem Pele - Pacote 200g'),
((SELECT id FROM categoria_item WHERE descricao = 'Frutas em Calda Enlatadas (Pêssego e Figo)' LIMIT 1), 'Pêssego em Calda Metades - Lata 450g'),
((SELECT id FROM categoria_item WHERE descricao = 'Sucos Concentrados e Néctares Esterilizados' LIMIT 1), 'Néctar de Uva Integral - Caixa 1 Litro'),
((SELECT id FROM categoria_item WHERE descricao = 'Sucos Concentrados e Néctares Esterilizados' LIMIT 1), 'Néctar de Laranja Integral - Caixa 1 Litro'),
((SELECT id FROM categoria_item WHERE descricao = 'Sucos Concentrados e Néctares Esterilizados' LIMIT 1), 'Suco Concentrado de Caju - Garrafa 500ml'),
((SELECT id FROM categoria_item WHERE descricao = 'Refrescos em Pó' LIMIT 1), 'Refresco em Pó Adoçado Sabor Laranja - Sachê 25g'),
((SELECT id FROM categoria_item WHERE descricao = 'Água Mineral sem Gás e com Gás' LIMIT 1), 'Água Mineral Natural sem Gás - Garrafa 1,5 Litro'),
((SELECT id FROM categoria_item WHERE descricao = 'Água de Coco Esterilizada' LIMIT 1), 'Água de Coco Integral Esterilizada - Caixa 1 Litro'),
((SELECT id FROM categoria_item WHERE descricao = 'Sopas Instantâneas e Cremes Desidratados' LIMIT 1), 'Sopa Desidratada de Legumes com Macarrão - Pacote 65g'),
((SELECT id FROM categoria_item WHERE descricao = 'Misturas Prontas para Bolo' LIMIT 1), 'Mistura Pronta para Bolo Sabor Chocolate - Pacote 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Misturas Prontas para Bolo' LIMIT 1), 'Mistura Pronta para Bolo Sabor Laranja - Pacote 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Sobremesas em Pó (Gelatinas, Pudins e Flans)' LIMIT 1), 'Gelatina em Pó Sabor Morango - Caixa 20g'),
((SELECT id FROM categoria_item WHERE descricao = 'Sobremesas em Pó (Gelatinas, Pudins e Flans)' LIMIT 1), 'Pó para Preparo de Pudim Sabor Baunilha - Caixa 50g'),
((SELECT id FROM categoria_item WHERE descricao = 'Fermento Químico e Biológico Seco' LIMIT 1), 'Fermento Químico em Pó para Bolos - Pote 100g'),
((SELECT id FROM categoria_item WHERE descricao = 'Coco Ralado e Leite de Coco' LIMIT 1), 'Coco Ralado Seco sem Açúcar - Pacote 100g'),
((SELECT id FROM categoria_item WHERE descricao = 'Coco Ralado e Leite de Coco' LIMIT 1), 'Leite de Coco Tradicional - Vidro 200ml'),
((SELECT id FROM categoria_item WHERE descricao = 'Milho para Pipoca e Milho para Canjica' LIMIT 1), 'Milho para Pipoca Tipo 1 - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Milho para Pipoca e Milho para Canjica' LIMIT 1), 'Milho Branco para Canjica - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Proteína Texturizada de Soja' LIMIT 1), 'Proteína Texturizada de Soja Média - Pacote 400g'),
((SELECT id FROM categoria_item WHERE descricao = 'Batata Palha e Salgadinhos de Milho Embalados' LIMIT 1), 'Batata Palha Tradicional - Pacote 100g'),
((SELECT id FROM categoria_item WHERE descricao = 'Barras de Cereais e Barras de Frutas' LIMIT 1), 'Barra de Cereais Castanha e Chocolate - Caixa com 3 unidades'),
((SELECT id FROM categoria_item WHERE descricao = 'Chocolates em Barra e Bombons' LIMIT 1), 'Chocolate ao Leite em Barra - Tablete 90g'),
((SELECT id FROM categoria_item WHERE descricao = 'Alimentos Sem Glúten (Celíacos)' LIMIT 1), 'Macarrão de Arroz Espaguete Sem Glúten - Pacote 500g'),
((SELECT id FROM categoria_item WHERE descricao = 'Alimentos Zero Lactose' LIMIT 1), 'Leite UHT Integral Zero Lactose - Caixa 1 Litro'),
((SELECT id FROM categoria_item WHERE descricao = 'Alimentos Diet e Zero Açúcar (Diabéticos)' LIMIT 1), 'Biscoito Maisena Zero Açúcar (Diet) - Pacote 150g'),
((SELECT id FROM categoria_item WHERE descricao = 'Cesta Básica Padrão (Kit Fechado)' LIMIT 1), 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Cesta Básica Padrão (Kit Fechado)' LIMIT 1), 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg'),
((SELECT id FROM categoria_item WHERE descricao = 'Cesta Natalina Completa (Kit Fechado)' LIMIT 1), 'Cesta Natalina Família (Panetone, Enlatados e Grãos) - Caixa 10kg');


-- Populacao da tabela DOACAO (80 registros)
INSERT INTO doacao (id_doador, id_campus, data_doacao)

SELECT 
    tabela_doador.id,
    tabela_campus.id,
    dados_doacao.data_doacao::DATE

FROM (VALUES
    ('Doador Anônimo', 'Coração Eucarístico', '2026-11-19'),
    ('Prof. Carlos Eduardo Pinto', 'Coração Eucarístico', '2026-11-17'),
    ('Restaurante Sabor Universitário', 'São Gabriel', '2026-11-14'),
    ('Distribuidora Grãos de Minas Ltda', 'Coração Eucarístico', '2026-11-17'),
    ('Isabela Cristina Pires', 'Coração Eucarístico', '2026-11-17'),
    ('Profa. Adriana Aparecida Neves', 'Lourdes', '2026-11-14'),
    ('Pedro Henrique Carvalho', 'São Gabriel', '2026-11-19'),
    ('Larissa Fernandes Gomes', 'Betim', '2026-11-23'),
    ('Sebastião Geraldo Coelho', 'Poços de Caldas', '2026-11-14'),
    ('Sandra Regina Magalhães', 'Barreiro', '2026-11-27'),
    ('Profa. Cláudia Regina Moura', 'Coração Eucarístico', '2026-11-17'),
    ('Rodrigo César Vieira', 'Coração Eucarístico', '2026-11-24'),
    ('Fernando Augusto Lopes', 'Lourdes', '2026-11-25'),
    ('Beatriz Oliveira Santos', 'Contagem', '2026-11-22'),
    ('Restaurante Sabor Universitário', 'Lourdes', '2026-11-19'),
    ('Prof. Roberto Campos Monteiro', 'Lourdes', '2026-11-26'),
    ('Fernando Augusto Lopes', 'Lourdes', '2026-11-20'),
    ('Doador Anônimo', 'Coração Eucarístico', '2026-11-20'),
    ('Lucas Gabriel Almeida', 'Coração Eucarístico', '2026-11-13'),
    ('Supermercado Bom Preço BH Ltda', 'São Gabriel', '2026-11-16'),
    ('Mariana Costa Ferreira', 'Lourdes', '2026-11-19'),
    ('Sandra Regina Magalhães', 'Barreiro', '2026-11-20'),
    ('Atacadão Mineiro de Alimentos S.A.', 'Coração Eucarístico', '2026-11-20'),
    ('Doador Anônimo', 'São Gabriel', '2026-11-20'),
    ('Matheus Ribeiro Alves', 'São Gabriel', '2026-11-18'),
    ('Livraria e Papelaria Acadêmica', 'Coração Eucarístico', '2026-11-21'),
    ('Natália Gonçalves Ramos', 'Contagem', '2026-11-26'),
    ('Beatriz Oliveira Santos', 'Contagem', '2026-11-15'),
    ('Profa. Renata Guimarães Lemos', 'São Gabriel', '2026-11-19'),
    ('Farmácia Saúde & Vida Ltda', 'Poços de Caldas', '2026-11-20'),
    ('Profa. Helena Maria Vasconcelos', 'São Gabriel', '2026-11-22'),
    ('Atacadão Mineiro de Alimentos S.A.', 'Contagem', '2026-11-17'),
    ('Doador Anônimo', 'Coração Eucarístico', '2026-11-13'),
    ('Maria Aparecida Oliveira', 'São Gabriel', '2026-11-27'),
    ('Gabriel Martins Rocha', 'Barreiro', '2026-11-17'),
    ('Thiago Mendes Nogueira', 'Betim', '2026-11-13'),
    ('Doador Anônimo', 'Contagem', '2026-11-23'),
    ('Prof. Sérgio Henrique Batista', 'Betim', '2026-11-13'),
    ('Doador Anônimo', 'Lourdes', '2026-11-23'),
    ('Aline Beatriz Machado', 'Serro', '2026-11-13'),
    ('Profa. Cláudia Regina Moura', 'Coração Eucarístico', '2026-11-13'),
    ('Doador Anônimo', 'Serro', '2026-11-26'),
    ('Leonardo Augusto Fonseca', 'Barreiro', '2026-11-20'),
    ('José Antônio da Silva', 'Betim', '2026-11-17'),
    ('Bruno Dias Nascimento', 'Contagem', '2026-11-17'),
    ('José Antônio da Silva', 'Betim', '2026-11-24'),
    ('Ricardo Azevedo Siqueira', 'Serro', '2026-11-20'),
    ('Daniela Soares Amaral', 'Barreiro', '2026-11-20'),
    ('Supermercado Bom Preço BH Ltda', 'Coração Eucarístico', '2026-11-18'),
    ('Amanda Cardoso Teixeira', 'São Gabriel', '2026-11-18'),
    ('Doador Anônimo', 'Poços de Caldas', '2026-11-27'),
    ('Atacadão Mineiro de Alimentos S.A.', 'Betim', '2026-11-15'),
    ('Fernanda Castro Moreira', 'Poços de Caldas', '2026-11-27'),
    ('Geraldo Magela Tavares', 'Serro', '2026-11-27'),
    ('Supermercado Bom Preço BH Ltda', 'Barreiro', '2026-11-14'),
    ('Aline Beatriz Machado', 'Serro', '2026-11-20'),
    ('Profa. Patrícia Rezende Faria', 'Coração Eucarístico', '2026-11-19'),
    ('Livraria e Papelaria Acadêmica', 'São Gabriel', '2026-11-16'),
    ('Prof. Carlos Eduardo Pinto', 'Coração Eucarístico', '2026-11-24'),
    ('Doador Anônimo', 'São Gabriel', '2026-11-18'),
    ('Vinicius Araujo Correia', 'Poços de Caldas', '2026-11-17'),
    ('Doador Anônimo', 'Betim', '2026-11-26'),
    ('Lucas Gabriel Almeida', 'Coração Eucarístico', '2026-11-22'),
    ('Rafael Henrique Souza', 'São Gabriel', '2026-11-22'),
    ('Juliana Pereira Barbosa', 'Coração Eucarístico', '2026-11-16'),
    ('Pedro Henrique Carvalho', 'São Gabriel', '2026-11-13'),
    ('Marcos Vinícius Peixoto', 'Contagem', '2026-11-16'),
    ('Profa. Helena Maria Vasconcelos', 'São Gabriel', '2026-11-19'),
    ('Padaria e Confeitaria Pão Quente', 'Coração Eucarístico', '2026-11-25'),
    ('Camila Rodrigues Lima', 'Lourdes', '2026-11-20'),
    ('Tatiana Cristina Borges', 'Betim', '2026-11-27'),
    ('Padaria e Confeitaria Pão Quente', 'Barreiro', '2026-11-17'),
    ('Farmácia Saúde & Vida Ltda', 'Lourdes', '2026-11-23'),
    ('Luciana Helena Freitas', 'São Gabriel', '2026-11-17'),
    ('Doador Anônimo', 'Barreiro', '2026-11-15'),
    ('Distribuidora Grãos de Minas Ltda', 'Contagem', '2026-11-26'),
    ('Mariana Costa Ferreira', 'Lourdes', '2026-11-13'),
    ('Prof. Marcelo Tavares Duarte', 'Barreiro', '2026-11-16'),
    ('Gustavo Henrique Prado', 'Lourdes', '2026-11-23'),
    ('Prof. André Luiz Cunha', 'Poços de Caldas', '2026-11-26')
) AS dados_doacao(nome_doador, nome_campus, data_doacao)

JOIN doador AS tabela_doador 
    ON tabela_doador.nome = dados_doacao.nome_doador

JOIN campus_pastoral AS tabela_campus 
    ON tabela_campus.nome_campus = dados_doacao.nome_campus;


-- Populacao da tabela ITEM_DOACAO (193 registros)
INSERT INTO item_doacao (id_doacao, id_item, quantidade, data_validade)

SELECT 
    tabela_doacao.id,
    tabela_item.id,
    dados_item_doacao.quantidade,
    dados_item_doacao.data_validade::DATE

FROM (VALUES
    ('Doador Anônimo', 'Coração Eucarístico', '2026-11-19', 'Arroz Branco Tipo 1 - Pacote 5kg', 2, '2027-08-15'),
    ('Doador Anônimo', 'Coração Eucarístico', '2026-11-19', 'Feijão Carioca Tipo 1 - Pacote 1kg', 3, '2027-06-20'),
    ('Doador Anônimo', 'Coração Eucarístico', '2026-11-19', 'Óleo de Soja Refinado - Garrafa PET 900ml', 2, '2027-09-10'),

    ('Prof. Carlos Eduardo Pinto', 'Coração Eucarístico', '2026-11-17', 'Azeite de Oliva Extra Virgem - Vidro 500ml', 2, '2028-01-15'),
    ('Prof. Carlos Eduardo Pinto', 'Coração Eucarístico', '2026-11-17', 'Café Torrado e Moído Tradicional - Pacote 500g', 4, '2027-07-30'),
    ('Prof. Carlos Eduardo Pinto', 'Coração Eucarístico', '2026-11-17', 'Panetone Tradicional com Frutas - Caixa 500g', 3, '2027-03-15'),

    ('Restaurante Sabor Universitário', 'São Gabriel', '2026-11-14', 'Arroz Parboilizado Tipo 1 - Pacote 5kg', 15, '2027-09-20'),
    ('Restaurante Sabor Universitário', 'São Gabriel', '2026-11-14', 'Feijão Carioca Tipo 1 - Pacote 2kg', 15, '2027-07-10'),
    ('Restaurante Sabor Universitário', 'São Gabriel', '2026-11-14', 'Sal Refinado Iodado - Pacote 1kg', 10, '2028-11-01'),
    ('Restaurante Sabor Universitário', 'São Gabriel', '2026-11-14', 'Tempero Completo Alho e Sal - Pote 300g', 8, '2027-08-25'),

    ('Distribuidora Grãos de Minas Ltda', 'Coração Eucarístico', '2026-11-17', 'Arroz Branco Tipo 1 - Pacote 5kg', 30, '2027-10-12'),
    ('Distribuidora Grãos de Minas Ltda', 'Coração Eucarístico', '2026-11-17', 'Feijão Preto Tipo 1 - Pacote 2kg', 25, '2027-08-05'),
    ('Distribuidora Grãos de Minas Ltda', 'Coração Eucarístico', '2026-11-17', 'Lentilha Seca - Pacote 500g', 20, '2027-09-18'),
    ('Distribuidora Grãos de Minas Ltda', 'Coração Eucarístico', '2026-11-17', 'Grão-de-Bico Seco - Pacote 500g', 20, '2027-09-22'),

    ('Isabela Cristina Pires', 'Coração Eucarístico', '2026-11-17', 'Macarrão Espaguete com Ovos - Pacote 500g', 4, '2027-11-10'),
    ('Isabela Cristina Pires', 'Coração Eucarístico', '2026-11-17', 'Molho de Tomate Tradicional - Sachê 300g', 4, '2027-08-14'),

    ('Profa. Adriana Aparecida Neves', 'Lourdes', '2026-11-14', 'Arroz Integral Tipo 1 - Pacote 1kg', 3, '2027-07-25'),
    ('Profa. Adriana Aparecida Neves', 'Lourdes', '2026-11-14', 'Açúcar Demerara - Pacote 1kg', 3, '2028-03-10'),
    ('Profa. Adriana Aparecida Neves', 'Lourdes', '2026-11-14', 'Granola Tradicional com Castanhas e Passas - Pacote 250g', 2, '2027-06-15'),

    ('Pedro Henrique Carvalho', 'São Gabriel', '2026-11-19', 'Arroz Branco Tipo 1 - Pacote 2kg', 3, '2027-08-30'),
    ('Pedro Henrique Carvalho', 'São Gabriel', '2026-11-19', 'Feijão Preto Tipo 1 - Pacote 1kg', 3, '2027-07-12'),

    ('Larissa Fernandes Gomes', 'Betim', '2026-11-23', 'Achocolatado em Pó - Pacote 400g', 2, '2027-10-05'),
    ('Larissa Fernandes Gomes', 'Betim', '2026-11-23', 'Biscoito Maisena Tradicional - Pacote 350g', 3, '2027-06-18'),

    ('Sebastião Geraldo Coelho', 'Poços de Caldas', '2026-11-14', 'Fubá de Milho Mimoso - Pacote 1kg', 4, '2027-05-28'),
    ('Sebastião Geraldo Coelho', 'Poços de Caldas', '2026-11-14', 'Café Torrado e Moído Extra Forte - Pacote 250g', 4, '2027-07-19'),
    ('Sebastião Geraldo Coelho', 'Poços de Caldas', '2026-11-14', 'Goiabada Cascão em Barra - Pacote 300g', 2, '2027-09-01'),

    ('Sandra Regina Magalhães', 'Barreiro', '2026-11-27', 'Panetone Tradicional com Frutas Cristalizadas - Caixa 400g', 2, '2027-03-10'),
    ('Sandra Regina Magalhães', 'Barreiro', '2026-11-27', 'Leite Condensado Integral - Caixa 395g', 3, '2027-08-20'),
    ('Sandra Regina Magalhães', 'Barreiro', '2026-11-27', 'Creme de Leite UHT - Caixa 200g', 3, '2027-07-15'),

    ('Profa. Cláudia Regina Moura', 'Coração Eucarístico', '2026-11-17', 'Arroz Arbóreo para Risoto - Pacote 1kg', 2, '2027-09-12'),
    ('Profa. Cláudia Regina Moura', 'Coração Eucarístico', '2026-11-17', 'Palmito Pupunha em Rodelas - Vidro 300g', 2, '2028-04-10'),
    ('Profa. Cláudia Regina Moura', 'Coração Eucarístico', '2026-11-17', 'Pêssego em Calda Metades - Lata 450g', 2, '2028-06-20'),

    ('Rodrigo César Vieira', 'Coração Eucarístico', '2026-11-24', 'Macarrão Parafuso (Fusilli) - Pacote 500g', 5, '2027-12-01'),
    ('Rodrigo César Vieira', 'Coração Eucarístico', '2026-11-24', 'Sardinha em Óleo Comestível - Lata 125g', 6, '2028-08-15'),

    ('Fernando Augusto Lopes', 'Lourdes', '2026-11-25', 'Panetone com Gotas de Chocolate - Caixa 400g', 3, '2027-03-20'),
    ('Fernando Augusto Lopes', 'Lourdes', '2026-11-25', 'Néctar de Uva Integral - Caixa 1 Litro', 4, '2027-07-10'),

    ('Beatriz Oliveira Santos', 'Contagem', '2026-11-22', 'Leite UHT Integral - Caixa 1 Litro', 6, '2027-04-18'),
    ('Beatriz Oliveira Santos', 'Contagem', '2026-11-22', 'Biscoito Água e Sal Tradicional - Pacote 350g', 3, '2027-06-22'),

    ('Restaurante Sabor Universitário', 'Lourdes', '2026-11-19', 'Macarrão Espaguete de Sêmola - Pacote 1kg', 12, '2027-11-30'),
    ('Restaurante Sabor Universitário', 'Lourdes', '2026-11-19', 'Extrato de Tomate Concentrado - Lata 340g', 15, '2027-10-15'),
    ('Restaurante Sabor Universitário', 'Lourdes', '2026-11-19', 'Vinagre de Álcool Colorido - Garrafa 750ml', 10, '2028-05-10'),

    ('Prof. Roberto Campos Monteiro', 'Lourdes', '2026-11-26', 'Arroz Negro Integral - Pacote 500g', 2, '2027-08-14'),
    ('Prof. Roberto Campos Monteiro', 'Lourdes', '2026-11-26', 'Óleo Composto de Soja e Oliva - Lata 500ml', 3, '2027-11-20'),
    ('Prof. Roberto Campos Monteiro', 'Lourdes', '2026-11-26', 'Panetone Recheado Trufado - Caixa 500g', 2, '2027-03-18'),

    ('Fernando Augusto Lopes', 'Lourdes', '2026-11-20', 'Açúcar Cristal Especial - Pacote 2kg', 4, '2028-05-12'),
    ('Fernando Augusto Lopes', 'Lourdes', '2026-11-20', 'Café Solúvel Granulado - Vidro 100g', 2, '2028-02-28'),

    ('Doador Anônimo', 'Coração Eucarístico', '2026-11-20', 'Arroz Branco Tipo 1 - Pacote 1kg', 5, '2027-09-05'),
    ('Doador Anônimo', 'Coração Eucarístico', '2026-11-20', 'Macarrão Instantâneo Sabor Galinha - Pacote 85g', 10, '2027-06-30'),
    ('Doador Anônimo', 'Coração Eucarístico', '2026-11-20', 'Macarrão Instantâneo Sabor Carne - Pacote 85g', 10, '2027-06-30'),

    ('Lucas Gabriel Almeida', 'Coração Eucarístico', '2026-11-13', 'Feijão Carioca Tipo 1 - Pacote 1kg', 4, '2027-07-01'),
    ('Lucas Gabriel Almeida', 'Coração Eucarístico', '2026-11-13', 'Farinha de Milho Flocada (Flocão) - Pacote 500g', 4, '2027-06-14'),

    ('Supermercado Bom Preço BH Ltda', 'São Gabriel', '2026-11-16', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 20, '2027-06-15'),
    ('Supermercado Bom Preço BH Ltda', 'São Gabriel', '2026-11-16', 'Óleo de Soja Refinado - Garrafa PET 900ml', 30, '2027-10-20'),
    ('Supermercado Bom Preço BH Ltda', 'São Gabriel', '2026-11-16', 'Açúcar Cristal Especial - Pacote 5kg', 20, '2028-04-30'),

    ('Mariana Costa Ferreira', 'Lourdes', '2026-11-19', 'Chá de Camomila em Sachês - Caixa com 15 unidades', 3, '2028-01-10'),
    ('Mariana Costa Ferreira', 'Lourdes', '2026-11-19', 'Torrada Tradicional Levemente Salgada - Pacote 142g', 4, '2027-05-25'),
    ('Mariana Costa Ferreira', 'Lourdes', '2026-11-19', 'Geleia de Morango - Vidro 230g', 2, '2027-11-15'),

    ('Sandra Regina Magalhães', 'Barreiro', '2026-11-20', 'Farinha de Trigo Tradicional Tipo 1 - Pacote 1kg', 4, '2027-05-30'),
    ('Sandra Regina Magalhães', 'Barreiro', '2026-11-20', 'Amido de Milho - Caixa 500g', 2, '2028-03-15'),

    ('Atacadão Mineiro de Alimentos S.A.', 'Coração Eucarístico', '2026-11-20', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 35, '2027-06-30'),
    ('Atacadão Mineiro de Alimentos S.A.', 'Coração Eucarístico', '2026-11-20', 'Cesta Natalina Família (Panetone, Enlatados e Grãos) - Caixa 10kg', 25, '2027-03-25'),
    ('Atacadão Mineiro de Alimentos S.A.', 'Coração Eucarístico', '2026-11-20', 'Leite em Pó Integral Instantâneo - Pacote 400g', 40, '2027-09-15'),

    ('Doador Anônimo', 'São Gabriel', '2026-11-20', 'Feijão Fradinho - Pacote 1kg', 3, '2027-07-18'),
    ('Doador Anônimo', 'São Gabriel', '2026-11-20', 'Farinha de Mandioca Torrada - Pacote 1kg', 3, '2027-08-22'),

    ('Matheus Ribeiro Alves', 'São Gabriel', '2026-11-18', 'Macarrão Penne Rigate - Pacote 500g', 4, '2027-11-12'),
    ('Matheus Ribeiro Alves', 'São Gabriel', '2026-11-18', 'Molho de Tomate Manjericão - Sachê 300g', 4, '2027-08-19'),

    ('Livraria e Papelaria Acadêmica', 'Coração Eucarístico', '2026-11-21', 'Biscoito Recheado Sabor Chocolate - Pacote 130g', 20, '2027-07-05'),
    ('Livraria e Papelaria Acadêmica', 'Coração Eucarístico', '2026-11-21', 'Barra de Cereais Castanha e Chocolate - Caixa com 3 unidades', 15, '2027-06-28'),
    ('Livraria e Papelaria Acadêmica', 'Coração Eucarístico', '2026-11-21', 'Chocolate ao Leite em Barra - Tablete 90g', 15, '2027-08-10'),

    ('Natália Gonçalves Ramos', 'Contagem', '2026-11-26', 'Leite UHT Semidesnatado - Caixa 1 Litro', 6, '2027-04-22'),
    ('Natália Gonçalves Ramos', 'Contagem', '2026-11-26', 'Aveia em Flocos Finos - Caixa 165g', 3, '2027-09-14'),

    ('Beatriz Oliveira Santos', 'Contagem', '2026-11-15', 'Macarrão Talharim Ninho - Pacote 500g', 3, '2027-10-28'),
    ('Beatriz Oliveira Santos', 'Contagem', '2026-11-15', 'Milho Verde em Conserva - Lata 170g', 4, '2028-07-15'),
    ('Beatriz Oliveira Santos', 'Contagem', '2026-11-15', 'Ervilha em Conserva - Lata 170g', 4, '2028-07-15'),

    ('Profa. Renata Guimarães Lemos', 'São Gabriel', '2026-11-19', 'Bebida Vegetal de Soja Original - Caixa 1 Litro', 4, '2027-05-18'),
    ('Profa. Renata Guimarães Lemos', 'São Gabriel', '2026-11-19', 'Semente de Chia em Grãos - Pacote 200g', 2, '2027-11-05'),
    ('Profa. Renata Guimarães Lemos', 'São Gabriel', '2026-11-19', 'Macarrão de Arroz Espaguete Sem Glúten - Pacote 500g', 3, '2027-10-20'),

    ('Farmácia Saúde & Vida Ltda', 'Poços de Caldas', '2026-11-20', 'Fórmula Infantil de Partida (0 a 6 meses) - Lata 400g', 10, '2027-08-30'),
    ('Farmácia Saúde & Vida Ltda', 'Poços de Caldas', '2026-11-20', 'Fórmula Infantil de Seguimento (6 a 12 meses) - Lata 400g', 10, '2027-09-15'),
    ('Farmácia Saúde & Vida Ltda', 'Poços de Caldas', '2026-11-20', 'Composto Lácteo com Vitaminas e Ferro - Lata 400g', 12, '2027-10-10'),
    ('Farmácia Saúde & Vida Ltda', 'Poços de Caldas', '2026-11-20', 'Suplemento Nutricional Adulto Sabor Baunilha - Lata 400g', 8, '2027-11-20'),

    ('Profa. Helena Maria Vasconcelos', 'São Gabriel', '2026-11-22', 'Cereal Infantil de Arroz e Aveia - Lata 400g', 4, '2027-07-25'),
    ('Profa. Helena Maria Vasconcelos', 'São Gabriel', '2026-11-22', 'Farinha Láctea Tradicional - Pacote 210g', 4, '2027-06-30'),
    ('Profa. Helena Maria Vasconcelos', 'São Gabriel', '2026-11-22', 'Purê Infantil de Maçã e Banana - Pote 115g', 6, '2027-08-12'),

    ('Atacadão Mineiro de Alimentos S.A.', 'Contagem', '2026-11-17', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 30, '2027-06-20'),
    ('Atacadão Mineiro de Alimentos S.A.', 'Contagem', '2026-11-17', 'Arroz Branco Tipo 1 - Pacote 5kg', 25, '2027-09-28'),
    ('Atacadão Mineiro de Alimentos S.A.', 'Contagem', '2026-11-17', 'Feijão Carioca Tipo 1 - Pacote 1kg', 40, '2027-07-14'),

    ('Doador Anônimo', 'Coração Eucarístico', '2026-11-13', 'Macarrão Ave Maria para Sopa - Pacote 500g', 4, '2027-10-08'),
    ('Doador Anônimo', 'Coração Eucarístico', '2026-11-13', 'Sopa Desidratada de Legumes com Macarrão - Pacote 65g', 6, '2027-08-01'),

    ('Maria Aparecida Oliveira', 'São Gabriel', '2026-11-27', 'Polvilho Azedo - Pacote 500g', 3, '2027-07-11'),
    ('Maria Aparecida Oliveira', 'São Gabriel', '2026-11-27', 'Goma de Tapioca Hidratada - Pacote 500g', 3, '2027-04-15'),
    ('Maria Aparecida Oliveira', 'São Gabriel', '2026-11-27', 'Biscoito de Polvilho Tradicional - Pacote 100g', 4, '2027-05-10'),

    ('Gabriel Martins Rocha', 'Barreiro', '2026-11-17', 'Óleo de Milho Refinado - Garrafa PET 900ml', 3, '2027-09-25'),
    ('Gabriel Martins Rocha', 'Barreiro', '2026-11-17', 'Dueto Milho Verde e Ervilha em Conserva - Lata 170g', 4, '2028-06-18'),

    ('Thiago Mendes Nogueira', 'Betim', '2026-11-13', 'Açúcar Refinado Branco - Pacote 1kg', 5, '2028-03-20'),
    ('Thiago Mendes Nogueira', 'Betim', '2026-11-13', 'Sardinha ao Molho de Tomate - Lata 125g', 6, '2028-09-05'),

    ('Doador Anônimo', 'Contagem', '2026-11-23', 'Feijão Bolinha - Pacote 1kg', 2, '2027-07-19'),
    ('Doador Anônimo', 'Contagem', '2026-11-23', 'Feijão Jalo - Pacote 1kg', 2, '2027-07-19'),

    ('Prof. Sérgio Henrique Batista', 'Betim', '2026-11-13', 'Óleo de Girassol Refinado - Garrafa PET 900ml', 4, '2027-10-14'),
    ('Prof. Sérgio Henrique Batista', 'Betim', '2026-11-13', 'Polpa de Tomate Peneirada - Caixa 520g', 5, '2027-09-08'),

    ('Doador Anônimo', 'Lourdes', '2026-11-23', 'Chá Mate Tostado a Granel - Caixa 250g', 3, '2028-02-15'),
    ('Doador Anônimo', 'Lourdes', '2026-11-23', 'Biscoito Tipo Maria - Pacote 350g', 4, '2027-06-25'),

    ('Aline Beatriz Machado', 'Serro', '2026-11-13', 'Farinha de Mandioca Branca Fina - Pacote 1kg', 4, '2027-08-10'),
    ('Aline Beatriz Machado', 'Serro', '2026-11-13', 'Doce de Leite Pastoso Tradicional - Pote 400g', 3, '2027-07-22'),

    ('Profa. Cláudia Regina Moura', 'Coração Eucarístico', '2026-11-13', 'Ervilha Seca Partida - Pacote 500g', 4, '2027-09-30'),
    ('Profa. Cláudia Regina Moura', 'Coração Eucarístico', '2026-11-13', 'Orégano Desidratado - Pacote 50g', 3, '2028-01-20'),

    ('Doador Anônimo', 'Serro', '2026-11-26', 'Milho para Pipoca Tipo 1 - Pacote 500g', 4, '2027-08-18'),
    ('Doador Anônimo', 'Serro', '2026-11-26', 'Milho Branco para Canjica - Pacote 500g', 4, '2027-08-18'),

    ('Leonardo Augusto Fonseca', 'Barreiro', '2026-11-20', 'Carne Bovina em Conserva (Fiambre) - Lata 320g', 4, '2028-10-12'),
    ('Leonardo Augusto Fonseca', 'Barreiro', '2026-11-20', 'Feijoada Pronta Enlatada - Lata 830g', 3, '2028-09-25'),

    ('José Antônio da Silva', 'Betim', '2026-11-17', 'Farofa de Mandioca Temperada Pronta - Pacote 400g', 5, '2027-06-12'),
    ('José Antônio da Silva', 'Betim', '2026-11-17', 'Sal Grosso Churrasco Iodado - Pacote 1kg', 3, '2028-12-01'),

    ('Bruno Dias Nascimento', 'Contagem', '2026-11-17', 'Massa Seca Direto ao Forno para Lasanha - Caixa 500g', 3, '2027-11-05'),
    ('Bruno Dias Nascimento', 'Contagem', '2026-11-17', 'Massa Seca para Canelone - Caixa 500g', 2, '2027-11-05'),

    ('José Antônio da Silva', 'Betim', '2026-11-24', 'Uva-Passa Preta sem Semente - Pacote 200g', 4, '2027-07-15'),
    ('José Antônio da Silva', 'Betim', '2026-11-24', 'Ameixa Seca sem Caroço - Pacote 150g', 4, '2027-07-15'),
    ('José Antônio da Silva', 'Betim', '2026-11-24', 'Amendoim Torrado e Salgado sem Pele - Pacote 200g', 4, '2027-06-10'),

    ('Ricardo Azevedo Siqueira', 'Serro', '2026-11-20', 'Café Torrado e Moído Tradicional - Pacote 500g', 4, '2027-08-05'),
    ('Ricardo Azevedo Siqueira', 'Serro', '2026-11-20', 'Paçoca de Amendoim Rolha - Pote 200g', 3, '2027-06-28'),

    ('Daniela Soares Amaral', 'Barreiro', '2026-11-20', 'Farinha de Trigo com Fermento - Pacote 1kg', 4, '2027-05-22'),
    ('Daniela Soares Amaral', 'Barreiro', '2026-11-20', 'Mistura Pronta para Bolo Sabor Chocolate - Pacote 400g', 4, '2027-07-14'),
    ('Daniela Soares Amaral', 'Barreiro', '2026-11-20', 'Mistura Pronta para Bolo Sabor Laranja - Pacote 400g', 4, '2027-07-14'),

    ('Supermercado Bom Preço BH Ltda', 'Coração Eucarístico', '2026-11-18', 'Leite UHT Integral - Caixa 1 Litro', 48, '2027-04-25'),
    ('Supermercado Bom Preço BH Ltda', 'Coração Eucarístico', '2026-11-18', 'Seleta de Legumes em Conserva - Lata 170g', 30, '2028-08-10'),
    ('Supermercado Bom Preço BH Ltda', 'Coração Eucarístico', '2026-11-18', 'Panetone Tradicional com Frutas Cristalizadas - Caixa 400g', 24, '2027-03-20'),

    ('Amanda Cardoso Teixeira', 'São Gabriel', '2026-11-18', 'Cacau em Pó 50% - Caixa 200g', 2, '2027-11-30'),
    ('Amanda Cardoso Teixeira', 'São Gabriel', '2026-11-18', 'Coco Ralado Seco sem Açúcar - Pacote 100g', 4, '2027-09-12'),
    ('Amanda Cardoso Teixeira', 'São Gabriel', '2026-11-18', 'Leite de Coco Tradicional - Vidro 200ml', 4, '2027-10-05'),

    ('Doador Anônimo', 'Poços de Caldas', '2026-11-27', 'Leite UHT Desnatado - Caixa 1 Litro', 6, '2027-04-19'),
    ('Doador Anônimo', 'Poços de Caldas', '2026-11-27', 'Farelo de Aveia - Caixa 165g', 3, '2027-08-28'),

    ('Atacadão Mineiro de Alimentos S.A.', 'Betim', '2026-11-15', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 25, '2027-06-25'),
    ('Atacadão Mineiro de Alimentos S.A.', 'Betim', '2026-11-15', 'Macarrão Espaguete com Ovos - Pacote 500g', 50, '2027-12-10'),
    ('Atacadão Mineiro de Alimentos S.A.', 'Betim', '2026-11-15', 'Molho de Tomate Tradicional - Sachê 300g', 50, '2027-09-01'),

    ('Fernanda Castro Moreira', 'Poços de Caldas', '2026-11-27', 'Mistura para Cappuccino Tradicional em Pó - Pote 200g', 2, '2027-09-15'),
    ('Fernanda Castro Moreira', 'Poços de Caldas', '2026-11-27', 'Rosquinha Doce de Coco - Pacote 300g', 4, '2027-06-18'),

    ('Geraldo Magela Tavares', 'Serro', '2026-11-27', 'Colorau (Urucum) Moído - Pacote 100g', 5, '2027-11-20'),
    ('Geraldo Magela Tavares', 'Serro', '2026-11-27', 'Caldo de Galinha em Tabletes - Caixa com 6 cubos (57g)', 6, '2027-10-12'),

    ('Supermercado Bom Preço BH Ltda', 'Barreiro', '2026-11-14', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 20, '2027-06-18'),
    ('Supermercado Bom Preço BH Ltda', 'Barreiro', '2026-11-14', 'Atum Sólido ao Natural - Lata 170g', 24, '2028-11-15'),
    ('Supermercado Bom Preço BH Ltda', 'Barreiro', '2026-11-14', 'Atum Ralado em Óleo Comestível - Lata 170g', 24, '2028-11-15'),

    ('Aline Beatriz Machado', 'Serro', '2026-11-20', 'Açúcar Mascavo Integral - Pacote 1kg', 3, '2028-01-15'),
    ('Aline Beatriz Machado', 'Serro', '2026-11-20', 'Vinagre de Maçã - Garrafa 750ml', 3, '2028-04-20'),

    ('Profa. Patrícia Rezende Faria', 'Coração Eucarístico', '2026-11-19', 'Adoçante Líquido Dietético - Frasco 100ml', 3, '2028-06-10'),
    ('Profa. Patrícia Rezende Faria', 'Coração Eucarístico', '2026-11-19', 'Biscoito Maisena Zero Açúcar (Diet) - Pacote 150g', 4, '2027-06-12'),

    ('Livraria e Papelaria Acadêmica', 'São Gabriel', '2026-11-16', 'Néctar de Laranja Integral - Caixa 1 Litro', 12, '2027-07-08'),
    ('Livraria e Papelaria Acadêmica', 'São Gabriel', '2026-11-16', 'Refresco em Pó Adoçado Sabor Laranja - Sachê 25g', 30, '2027-12-15'),

    ('Prof. Carlos Eduardo Pinto', 'Coração Eucarístico', '2026-11-24', 'Azeitona Verde com Caroço - Sachê 120g', 5, '2027-10-30'),
    ('Prof. Carlos Eduardo Pinto', 'Coração Eucarístico', '2026-11-24', 'Batata Palha Tradicional - Pacote 100g', 5, '2027-05-15'),

    ('Doador Anônimo', 'São Gabriel', '2026-11-18', 'Salsicha Tradicional em Conserva - Lata 180g', 6, '2028-05-20'),
    ('Doador Anônimo', 'São Gabriel', '2026-11-18', 'Maionese Tradicional - Sachê 200g', 4, '2027-06-25'),

    ('Vinicius Araujo Correia', 'Poços de Caldas', '2026-11-17', 'Ketchup Tradicional - Frasco 400g', 3, '2027-08-14'),
    ('Vinicius Araujo Correia', 'Poços de Caldas', '2026-11-17', 'Molho de Soja (Shoyu) Tradicional - Frasco 150ml', 3, '2028-02-10'),

    ('Doador Anônimo', 'Betim', '2026-11-26', 'Farinha de Rosca Tradicional - Pacote 500g', 3, '2027-07-09'),
    ('Doador Anônimo', 'Betim', '2026-11-26', 'Proteína Texturizada de Soja Média - Pacote 400g', 4, '2027-09-18'),

    ('Lucas Gabriel Almeida', 'Coração Eucarístico', '2026-11-22', 'Água Mineral Natural sem Gás - Garrafa 1,5 Litro', 12, '2027-11-20'),
    ('Lucas Gabriel Almeida', 'Coração Eucarístico', '2026-11-22', 'Água de Coco Integral Esterilizada - Caixa 1 Litro', 6, '2027-08-15'),

    ('Rafael Henrique Souza', 'São Gabriel', '2026-11-22', 'Gelatina em Pó Sabor Morango - Caixa 20g', 10, '2028-03-10'),
    ('Rafael Henrique Souza', 'São Gabriel', '2026-11-22', 'Pó para Preparo de Pudim Sabor Baunilha - Caixa 50g', 8, '2028-02-20'),

    ('Juliana Pereira Barbosa', 'Coração Eucarístico', '2026-11-16', 'Leite em Pó Desnatado - Lata 300g', 3, '2027-09-22'),
    ('Juliana Pereira Barbosa', 'Coração Eucarístico', '2026-11-16', 'Leite UHT Integral Zero Lactose - Caixa 1 Litro', 6, '2027-04-28'),

    ('Pedro Henrique Carvalho', 'São Gabriel', '2026-11-13', 'Biscoito Salgado Integral - Pacote 350g', 4, '2027-06-19'),
    ('Pedro Henrique Carvalho', 'São Gabriel', '2026-11-13', 'Suco Concentrado de Caju - Garrafa 500ml', 3, '2027-08-25'),

    ('Marcos Vinícius Peixoto', 'Contagem', '2026-11-16', 'Arroz Branco Tipo 1 - Pacote 5kg', 3, '2027-09-10'),
    ('Marcos Vinícius Peixoto', 'Contagem', '2026-11-16', 'Óleo de Soja Refinado - Garrafa PET 900ml', 4, '2027-10-05'),

    ('Profa. Helena Maria Vasconcelos', 'São Gabriel', '2026-11-19', 'Panetone com Gotas de Chocolate - Caixa 400g', 4, '2027-03-16'),
    ('Profa. Helena Maria Vasconcelos', 'São Gabriel', '2026-11-19', 'Leite em Pó Integral Instantâneo - Pacote 400g', 5, '2027-08-30'),

    ('Padaria e Confeitaria Pão Quente', 'Coração Eucarístico', '2026-11-25', 'Panetone Tradicional com Frutas Cristalizadas - Caixa 400g', 20, '2027-03-12'),
    ('Padaria e Confeitaria Pão Quente', 'Coração Eucarístico', '2026-11-25', 'Panetone com Gotas de Chocolate - Caixa 400g', 20, '2027-03-12'),
    ('Padaria e Confeitaria Pão Quente', 'Coração Eucarístico', '2026-11-25', 'Fermento Químico em Pó para Bolos - Pote 100g', 15, '2027-10-01'),

    ('Camila Rodrigues Lima', 'Lourdes', '2026-11-20', 'Arroz Branco Tipo 1 - Pacote 2kg', 4, '2027-08-25'),
    ('Camila Rodrigues Lima', 'Lourdes', '2026-11-20', 'Feijão Carioca Tipo 1 - Pacote 1kg', 4, '2027-07-10'),

    ('Tatiana Cristina Borges', 'Betim', '2026-11-27', 'Leite Condensado Integral - Caixa 395g', 5, '2027-09-10'),
    ('Tatiana Cristina Borges', 'Betim', '2026-11-27', 'Creme de Leite UHT - Caixa 200g', 5, '2027-08-05'),

    ('Padaria e Confeitaria Pão Quente', 'Barreiro', '2026-11-17', 'Panetone Tradicional com Frutas - Caixa 500g', 18, '2027-03-14'),
    ('Padaria e Confeitaria Pão Quente', 'Barreiro', '2026-11-17', 'Torrada Tradicional Levemente Salgada - Pacote 142g', 25, '2027-05-20'),

    ('Farmácia Saúde & Vida Ltda', 'Lourdes', '2026-11-23', 'Leite UHT Integral Zero Lactose - Caixa 1 Litro', 24, '2027-04-30'),
    ('Farmácia Saúde & Vida Ltda', 'Lourdes', '2026-11-23', 'Biscoito Maisena Zero Açúcar (Diet) - Pacote 150g', 20, '2027-06-28'),
    ('Farmácia Saúde & Vida Ltda', 'Lourdes', '2026-11-23', 'Suplemento Nutricional Adulto Sabor Baunilha - Lata 400g', 10, '2027-11-15'),

    ('Luciana Helena Freitas', 'São Gabriel', '2026-11-17', 'Macarrão Espaguete com Ovos - Pacote 500g', 5, '2027-11-18'),
    ('Luciana Helena Freitas', 'São Gabriel', '2026-11-17', 'Café Torrado e Moído Tradicional - Pacote 500g', 3, '2027-07-28'),

    ('Doador Anônimo', 'Barreiro', '2026-11-15', 'Feijão Preto Tipo 1 - Pacote 1kg', 4, '2027-07-08'),
    ('Doador Anônimo', 'Barreiro', '2026-11-15', 'Açúcar Refinado Branco - Pacote 1kg', 4, '2028-04-01'),

    ('Distribuidora Grãos de Minas Ltda', 'Contagem', '2026-11-26', 'Arroz Parboilizado Tipo 1 - Pacote 5kg', 25, '2027-09-30'),
    ('Distribuidora Grãos de Minas Ltda', 'Contagem', '2026-11-26', 'Feijão Carioca Tipo 1 - Pacote 2kg', 25, '2027-07-22'),
    ('Distribuidora Grãos de Minas Ltda', 'Contagem', '2026-11-26', 'Lentilha Seca - Pacote 500g', 15, '2027-09-25'),

    ('Mariana Costa Ferreira', 'Lourdes', '2026-11-13', 'Achocolatado em Pó - Pacote 400g', 3, '2027-10-12'),
    ('Mariana Costa Ferreira', 'Lourdes', '2026-11-13', 'Biscoito Maisena Tradicional - Pacote 350g', 4, '2027-06-20'),

    ('Prof. Marcelo Tavares Duarte', 'Barreiro', '2026-11-16', 'Sardinha em Óleo Comestível - Lata 125g', 8, '2028-08-30'),
    ('Prof. Marcelo Tavares Duarte', 'Barreiro', '2026-11-16', 'Extrato de Tomate Concentrado - Lata 340g', 6, '2027-10-22'),

    ('Gustavo Henrique Prado', 'Lourdes', '2026-11-23', 'Panetone Recheado Trufado - Caixa 500g', 3, '2027-03-19'),
    ('Gustavo Henrique Prado', 'Lourdes', '2026-11-23', 'Néctar de Uva Integral - Caixa 1 Litro', 4, '2027-07-15'),

    ('Prof. André Luiz Cunha', 'Poços de Caldas', '2026-11-26', 'Cesta Natalina Família (Panetone, Enlatados e Grãos) - Caixa 10kg', 3, '2027-03-22'),
    ('Prof. André Luiz Cunha', 'Poços de Caldas', '2026-11-26', 'Azeite de Oliva Extra Virgem - Vidro 500ml', 2, '2028-01-25')

) AS dados_item_doacao(nome_doador, nome_campus, data_doacao, descricao_item, quantidade, data_validade)

JOIN doador AS tabela_doador 
    ON tabela_doador.nome = dados_item_doacao.nome_doador

JOIN campus_pastoral AS tabela_campus 
    ON tabela_campus.nome_campus = dados_item_doacao.nome_campus

JOIN doacao AS tabela_doacao 
    ON tabela_doacao.id_doador = tabela_doador.id
    AND tabela_doacao.id_campus = tabela_campus.id
    AND tabela_doacao.data_doacao = dados_item_doacao.data_doacao::DATE

JOIN item AS tabela_item 
    ON tabela_item.descricao = dados_item_doacao.descricao_item;


-- Populacao da tabela DISTRIBUICAO (114 registros)
INSERT INTO distribuicao (id_projeto_extensao, id_receptor, id_campus, data_entrega)
SELECT
    p.id,
    r.id,
    c.id,
    v.data_entrega::DATE
FROM (VALUES
    (NULL, 'Beneficiário Anônimo (LGPD)', 'Barreiro', '2026-12-02'),
    (NULL, 'Beneficiário Anônimo (LGPD)', 'Betim', '2026-12-03'),
    (NULL, 'Beneficiário Anônimo (LGPD)', 'Contagem', '2026-12-04'),
    (NULL, 'Beneficiário Anônimo (LGPD)', 'Coração Eucarístico', '2026-12-05'),
    (NULL, 'Beneficiário Anônimo (LGPD)', 'Lourdes', '2026-12-07'),
    (NULL, 'Beneficiário Anônimo (LGPD)', 'Poços de Caldas', '2026-12-08'),
    (NULL, 'Beneficiário Anônimo (LGPD)', 'São Gabriel', '2026-12-09'),
    (NULL, 'Beneficiário Anônimo (LGPD)', 'Serro', '2026-12-10'),
    (NULL, 'Obra Social Comunidade Solidária - Barreiro', 'Barreiro', '2026-12-18'),
    (NULL, 'Centro de Apoio Familiar Jardim Teresópolis', 'Betim', '2026-12-18'),
    (NULL, 'Instituto Comunitário Nova Contagem', 'Contagem', '2026-12-18'),
    (NULL, 'Associação Comunitária Cabana Solidária', 'Coração Eucarístico', '2026-12-19'),
    (NULL, 'Obra Social Aglomerado da Serra', 'Lourdes', '2026-12-19'),
    (NULL, 'Associação Beneficente Jardim Kennedy', 'Poços de Caldas', '2026-12-19'),
    (NULL, 'Centro Comunitário São Gabriel', 'São Gabriel', '2026-12-19'),

    ('Inclusão Digital na Terceira Idade', 'Obra Social Comunidade Solidária - Barreiro', 'Barreiro', '2026-12-03'),
    ('Reforço Escolar e Letramento Infantil', 'Creche Comunitária Sementes do Amanhã', 'Barreiro', '2026-12-03'),
    ('Acolhimento Psicossocial a Famílias em Vulnerabilidade', 'Maria das Graças Oliveira', 'Barreiro', '2026-12-04'),
    ('Apoio Jurídico Comunitário e Cidadania', 'Geraldo Magela Ribeiro', 'Barreiro', '2026-12-04'),
    ('Educação Alimentar e Segurança Nutricional', 'Adriana Cristina Martins', 'Barreiro', '2026-12-05'),
    ('Educação Financeira para Famílias de Baixa Renda', 'Carlos Alberto Barbosa', 'Barreiro', '2026-12-05'),
    ('Arquitetura Solidária e Melhorias Habitacionais', 'Diego Antônio Freitas', 'Barreiro', '2026-12-07'),
    ('Atenção Primária à Saúde da Mulher e da Gestante', 'Jéssica Maria Borges', 'Barreiro', '2026-12-07'),
    ('Empreendedorismo Social e Economia Solidária', 'Lucas Gabriel Machado', 'Barreiro', '2026-12-08'),
    ('Arte, Cultura e Música na Periferia', 'Gabriela Santos Ramos', 'Barreiro', '2026-12-08'),
    ('Fisioterapia Preventiva e Reabilitação Comunitária', 'Pedro Henrique Vieira', 'Barreiro', '2026-12-09'),
    ('Mediação de Conflitos e Direitos Humanos', 'Mariana Costa Duarte', 'Barreiro', '2026-12-09'),
    ('Cuidado Integral ao Idoso Institucionalizado', 'Sebastião Gomes da Silva', 'Barreiro', '2026-12-10'),
    ('Apoio Pedagógico a Jovens e Adultos (EJA)', 'Tereza Cristina Almeida', 'Barreiro', '2026-12-10'),

    ('Acolhimento Psicossocial a Famílias em Vulnerabilidade', 'Centro de Apoio Familiar Jardim Teresópolis', 'Betim', '2026-12-04'),
    ('Cuidado Integral ao Idoso Institucionalizado', 'Casa de Acolhida Recanto da Paz', 'Betim', '2026-12-04'),
    ('Educação Alimentar e Segurança Nutricional', 'Sandra Regina Carvalho', 'Betim', '2026-12-05'),
    ('Apoio Jurídico Comunitário e Cidadania', 'Paulo César Nascimento', 'Betim', '2026-12-05'),
    ('Atenção Primária à Saúde da Mulher e da Gestante', 'Rosângela Aparecida Dias', 'Betim', '2026-12-07'),
    ('Inclusão Digital na Terceira Idade', 'João Batista Mendes', 'Betim', '2026-12-07'),
    ('Saúde Bucal nas Escolas Públicas', 'Márcia Regina Teixeira', 'Betim', '2026-12-08'),
    ('Arquitetura Solidária e Melhorias Habitacionais', 'Edson Luiz Monteiro', 'Betim', '2026-12-08'),
    ('Empreendedorismo Social e Economia Solidária', 'Bruna Rafaela Tavares', 'Betim', '2026-12-09'),
    ('Fisioterapia Preventiva e Reabilitação Comunitária', 'Valdir Antônio Pereira', 'Betim', '2026-12-09'),
    ('Educação Financeira para Famílias de Baixa Renda', 'Célia Maria dos Santos', 'Betim', '2026-12-10'),
    ('Mediação de Conflitos e Direitos Humanos', 'Roberto Alves Ferreira', 'Betim', '2026-12-10'),
    ('Apoio Pedagógico a Jovens e Adultos (EJA)', 'Elaine Cristina Souza', 'Betim', '2026-12-11'),

    ('Empreendedorismo Social e Economia Solidária', 'Instituto Comunitário Nova Contagem', 'Contagem', '2026-12-05'),
    ('Arte, Cultura e Música na Periferia', 'Núcleo Social Petrolândia Unida', 'Contagem', '2026-12-05'),
    ('Apoio Jurídico Comunitário e Cidadania', 'Cláudia Ferreira Cardoso', 'Contagem', '2026-12-07'),
    ('Arquitetura Solidária e Melhorias Habitacionais', 'Roberto Carlos Araújo', 'Contagem', '2026-12-07'),
    ('Educação Alimentar e Segurança Nutricional', 'Eliane Souza Rocha', 'Contagem', '2026-12-08'),
    ('Apoio Pedagógico a Jovens e Adultos (EJA)', 'Valdir José de Almeida', 'Contagem', '2026-12-08'),
    ('Reforço Escolar e Letramento Infantil', 'Sônia Maria Pinto', 'Contagem', '2026-12-09'),
    ('Mediação de Conflitos e Direitos Humanos', 'Marcos Vinícius Correia', 'Contagem', '2026-12-09'),
    ('Educação Financeira para Famílias de Baixa Renda', 'Felipe Augusto Silveira', 'Contagem', '2026-12-10'),
    ('Acolhimento Psicossocial a Famílias em Vulnerabilidade', 'Raimunda Nonata Lima', 'Contagem', '2026-12-10'),
    ('Fisioterapia Preventiva e Reabilitação Comunitária', 'José Geraldo Martins', 'Contagem', '2026-12-11'),
    ('Atenção Primária à Saúde da Mulher e da Gestante', 'Patrícia Helena Gomes', 'Contagem', '2026-12-11'),
    ('Saúde Bucal nas Escolas Públicas', 'Antônio Carlos Rodrigues', 'Contagem', '2026-12-12'),

    ('Mediação de Conflitos e Direitos Humanos', 'Associação Comunitária Cabana Solidária', 'Coração Eucarístico', '2026-12-07'),
    ('Acolhimento Psicossocial a Famílias em Vulnerabilidade', 'Centro Social Dom Cabral e Região', 'Coração Eucarístico', '2026-12-07'),
    ('Arquitetura Solidária e Melhorias Habitacionais', 'Antônio Marcos Pereira', 'Coração Eucarístico', '2026-12-08'),
    ('Inclusão Digital na Terceira Idade', 'Terezinha de Jesus Gomes', 'Coração Eucarístico', '2026-12-08'),
    ('Apoio Jurídico Comunitário e Cidadania', 'Flávio Henrique Lima', 'Coração Eucarístico', '2026-12-09'),
    ('Reforço Escolar e Letramento Infantil', 'Natália Gomes Oliveira', 'Coração Eucarístico', '2026-12-09'),
    ('Saúde Bucal nas Escolas Públicas', 'Leonardo Silva Martins', 'Coração Eucarístico', '2026-12-10'),
    ('Atenção Primária à Saúde da Mulher e da Gestante', 'Carolina Andrade Dias', 'Coração Eucarístico', '2026-12-10'),
    ('Educação Financeira para Famílias de Baixa Renda', 'Henrique César Barbosa', 'Coração Eucarístico', '2026-12-11'),
    ('Educação Alimentar e Segurança Nutricional', 'Amanda Ferreira Nascimento', 'Coração Eucarístico', '2026-12-11'),
    ('Arte, Cultura e Música na Periferia', 'Vinícius Souza Teixeira', 'Coração Eucarístico', '2026-12-12'),
    ('Empreendedorismo Social e Economia Solidária', 'Simone Alves Moreira', 'Coração Eucarístico', '2026-12-12'),
    ('Fisioterapia Preventiva e Reabilitação Comunitária', 'Rodrigo Batista Rocha', 'Coração Eucarístico', '2026-12-14'),
    ('Apoio Pedagógico a Jovens e Adultos (EJA)', 'Luciana Ferreira Costa', 'Coração Eucarístico', '2026-12-14'),
    ('Cuidado Integral ao Idoso Institucionalizado', 'Marcelo Dias Carvalho', 'Coração Eucarístico', '2026-12-15'),

    ('Arte, Cultura e Música na Periferia', 'Obra Social Aglomerado da Serra', 'Lourdes', '2026-12-08'),
    ('Acolhimento Psicossocial a Famílias em Vulnerabilidade', 'Casa de Apoio Morro das Pedras', 'Lourdes', '2026-12-08'),
    ('Apoio Pedagógico a Jovens e Adultos (EJA)', 'José Carlos Ferreira da Silva', 'Lourdes', '2026-12-09'),
    ('Educação Alimentar e Segurança Nutricional', 'Ana Paula Souza Santos', 'Lourdes', '2026-12-09'),
    ('Cuidado Integral ao Idoso Institucionalizado', 'Francisca das Chagas Lima', 'Lourdes', '2026-12-10'),
    ('Inclusão Digital na Terceira Idade', 'Raimundo Nonato Costa', 'Lourdes', '2026-12-10'),
    ('Reforço Escolar e Letramento Infantil', 'Aline Cristina Ribeiro', 'Lourdes', '2026-12-11'),
    ('Apoio Jurídico Comunitário e Cidadania', 'Sabrina Helena Lopes', 'Lourdes', '2026-12-11'),
    ('Educação Financeira para Famílias de Baixa Renda', 'Gustavo Henrique Alves', 'Lourdes', '2026-12-12'),
    ('Atenção Primária à Saúde da Mulher e da Gestante', 'Bianca Cristina Rocha', 'Lourdes', '2026-12-12'),
    ('Fisioterapia Preventiva e Reabilitação Comunitária', 'Rafael Henrique Coelho', 'Lourdes', '2026-12-14'),
    ('Empreendedorismo Social e Economia Solidária', 'Camila Fernanda Matos', 'Lourdes', '2026-12-14'),
    ('Mediação de Conflitos e Direitos Humanos', 'Priscila Alves Guimarães', 'Lourdes', '2026-12-15'),
    ('Saúde Bucal nas Escolas Públicas', 'Daniela Souza Neves', 'Lourdes', '2026-12-15'),

    ('Educação Alimentar e Segurança Nutricional', 'Centro Comunitário São Gabriel', 'São Gabriel', '2026-12-10'),
    ('Saúde Bucal nas Escolas Públicas', 'Lúcia Helena Rodrigues', 'São Gabriel', '2026-12-10'),
    ('Inclusão Digital na Terceira Idade', 'Sebastião Alves Moreira', 'São Gabriel', '2026-12-11'),
    ('Acolhimento Psicossocial a Famílias em Vulnerabilidade', 'Marlene dos Santos Silva', 'São Gabriel', '2026-12-11'),
    ('Arquitetura Solidária e Melhorias Habitacionais', 'Reginaldo Pereira Lopes', 'São Gabriel', '2026-12-12'),
    ('Reforço Escolar e Letramento Infantil', 'Simone Cristina Azevedo', 'São Gabriel', '2026-12-12'),
    ('Empreendedorismo Social e Economia Solidária', 'Fábio Júnior da Costa', 'São Gabriel', '2026-12-14'),
    ('Cuidado Integral ao Idoso Institucionalizado', 'Denise Aparecida Castro', 'São Gabriel', '2026-12-14'),
    ('Apoio Jurídico Comunitário e Cidadania', 'Ronaldo César Faria', 'São Gabriel', '2026-12-15'),
    ('Atenção Primária à Saúde da Mulher e da Gestante', 'Silvia Helena Pacheco', 'São Gabriel', '2026-12-15'),
    ('Arte, Cultura e Música na Periferia', 'Leandro Augusto Dias', 'São Gabriel', '2026-12-16'),
    ('Mediação de Conflitos e Direitos Humanos', 'Mônica Cristina Peixoto', 'São Gabriel', '2026-12-16'),
    ('Educação Financeira para Famílias de Baixa Renda', 'Wagner Luiz Siqueira', 'São Gabriel', '2026-12-17'),

    ('Apoio Pedagógico a Jovens e Adultos (EJA)', 'Associação Beneficente Jardim Kennedy', 'Poços de Caldas', '2026-12-11'),
    ('Cuidado Integral ao Idoso Institucionalizado', 'Lar Comunitário Vila Togni', 'Poços de Caldas', '2026-12-11'),
    ('Fisioterapia Preventiva e Reabilitação Comunitária', 'Neuza Aparecida Freitas', 'Poços de Caldas', '2026-12-12'),
    ('Inclusão Digital na Terceira Idade', 'Benedito Antônio Borges', 'Poços de Caldas', '2026-12-12'),
    ('Reforço Escolar e Letramento Infantil', 'Luciana Helena Machado', 'Poços de Caldas', '2026-12-14'),
    ('Apoio Jurídico Comunitário e Cidadania', 'José Maria da Conceição', 'Poços de Caldas', '2026-12-14'),
    ('Educação Alimentar e Segurança Nutricional', 'Aparecida de Fátima Ramos', 'Poços de Caldas', '2026-12-15'),
    ('Arquitetura Solidária e Melhorias Habitacionais', 'Antônio Carlos Magalhães', 'Poços de Caldas', '2026-12-15'),
    ('Atenção Primária à Saúde da Mulher e da Gestante', 'Helena Maria de Lourdes', 'Poços de Caldas', '2026-12-16'),
    ('Saúde Bucal nas Escolas Públicas', 'Francisco das Chagas Neto', 'Poços de Caldas', '2026-12-16'),

    ('Acolhimento Psicossocial a Famílias em Vulnerabilidade', 'Obra Social Vale do Jequitinhonha - Serro', 'Serro', '2026-12-12'),
    ('Inclusão Digital na Terceira Idade', 'Vicente de Paula Vieira', 'Serro', '2026-12-14'),
    ('Saúde Bucal nas Escolas Públicas', 'Conceição Aparecida Duarte', 'Serro', '2026-12-14'),
    ('Arte, Cultura e Música na Periferia', 'Joaquim Ferreira Neto', 'Serro', '2026-12-15'),
    ('Educação Financeira para Famílias de Baixa Renda', 'Willian César Cardoso', 'Serro', '2026-12-15'),
    ('Apoio Pedagógico a Jovens e Adultos (EJA)', 'Maria Aparecida Pimenta', 'Serro', '2026-12-16'),
    ('Fisioterapia Preventiva e Reabilitação Comunitária', 'José Raimundo Queiroz', 'Serro', '2026-12-16')
) AS v(nome_projeto, nome_receptor, nome_campus, data_entrega)
JOIN receptor r ON r.nome = v.nome_receptor
JOIN campus_pastoral c ON c.nome_campus = v.nome_campus
LEFT JOIN projeto_extensao p ON p.nome_projeto = v.nome_projeto;


-- Populacao da tabela ITEM_DISTRIBUICAO (271 registros)
INSERT INTO item_distribuicao (id_item, id_distribuicao, quantidade)
SELECT
    tabela_item.id,
    tabela_distribuicao.id,
    dados.quantidade
FROM (VALUES
    ('Beneficiário Anônimo (LGPD)', 'Barreiro', '2026-12-02', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 1),
    ('Beneficiário Anônimo (LGPD)', 'Barreiro', '2026-12-02', 'Atum Sólido ao Natural - Lata 170g', 2),

    ('Obra Social Comunidade Solidária - Barreiro', 'Barreiro', '2026-12-18', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 8),
    ('Obra Social Comunidade Solidária - Barreiro', 'Barreiro', '2026-12-18', 'Panetone Tradicional com Frutas - Caixa 500g', 8),
    ('Obra Social Comunidade Solidária - Barreiro', 'Barreiro', '2026-12-18', 'Torrada Tradicional Levemente Salgada - Pacote 142g', 10),

    ('Obra Social Comunidade Solidária - Barreiro', 'Barreiro', '2026-12-03', 'Atum Sólido ao Natural - Lata 170g', 10),
    ('Obra Social Comunidade Solidária - Barreiro', 'Barreiro', '2026-12-03', 'Atum Ralado em Óleo Comestível - Lata 170g', 10),

    ('Creche Comunitária Sementes do Amanhã', 'Barreiro', '2026-12-03', 'Torrada Tradicional Levemente Salgada - Pacote 142g', 10),
    ('Creche Comunitária Sementes do Amanhã', 'Barreiro', '2026-12-03', 'Mistura Pronta para Bolo Sabor Chocolate - Pacote 400g', 3),
    ('Creche Comunitária Sementes do Amanhã', 'Barreiro', '2026-12-03', 'Mistura Pronta para Bolo Sabor Laranja - Pacote 400g', 3),

    ('Maria das Graças Oliveira', 'Barreiro', '2026-12-04', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 2),
    ('Maria das Graças Oliveira', 'Barreiro', '2026-12-04', 'Panetone Tradicional com Frutas - Caixa 500g', 2),

    ('Geraldo Magela Ribeiro', 'Barreiro', '2026-12-04', 'Feijão Preto Tipo 1 - Pacote 1kg', 3),
    ('Geraldo Magela Ribeiro', 'Barreiro', '2026-12-04', 'Carne Bovina em Conserva (Fiambre) - Lata 320g', 3),

    ('Adriana Cristina Martins', 'Barreiro', '2026-12-05', 'Óleo de Milho Refinado - Garrafa PET 900ml', 2),
    ('Adriana Cristina Martins', 'Barreiro', '2026-12-05', 'Dueto Milho Verde e Ervilha em Conserva - Lata 170g', 3),
    ('Adriana Cristina Martins', 'Barreiro', '2026-12-05', 'Extrato de Tomate Concentrado - Lata 340g', 3),

    ('Carlos Alberto Barbosa', 'Barreiro', '2026-12-05', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 2),
    ('Carlos Alberto Barbosa', 'Barreiro', '2026-12-05', 'Sardinha em Óleo Comestível - Lata 125g', 4),

    ('Diego Antônio Freitas', 'Barreiro', '2026-12-07', 'Feijoada Pronta Enlatada - Lata 830g', 2),
    ('Diego Antônio Freitas', 'Barreiro', '2026-12-07', 'Atum Ralado em Óleo Comestível - Lata 170g', 6),

    ('Jéssica Maria Borges', 'Barreiro', '2026-12-07', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 2),
    ('Jéssica Maria Borges', 'Barreiro', '2026-12-07', 'Atum Sólido ao Natural - Lata 170g', 4),

    ('Lucas Gabriel Machado', 'Barreiro', '2026-12-08', 'Farinha de Trigo Tradicional Tipo 1 - Pacote 1kg', 3),
    ('Lucas Gabriel Machado', 'Barreiro', '2026-12-08', 'Farinha de Trigo com Fermento - Pacote 1kg', 3),
    ('Lucas Gabriel Machado', 'Barreiro', '2026-12-08', 'Açúcar Refinado Branco - Pacote 1kg', 3),

    ('Gabriela Santos Ramos', 'Barreiro', '2026-12-08', 'Leite Condensado Integral - Caixa 395g', 2),
    ('Gabriela Santos Ramos', 'Barreiro', '2026-12-08', 'Creme de Leite UHT - Caixa 200g', 2),
    ('Gabriela Santos Ramos', 'Barreiro', '2026-12-08', 'Amido de Milho - Caixa 500g', 2),

    ('Pedro Henrique Vieira', 'Barreiro', '2026-12-09', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 2),
    ('Pedro Henrique Vieira', 'Barreiro', '2026-12-09', 'Sardinha em Óleo Comestível - Lata 125g', 3),

    ('Mariana Costa Duarte', 'Barreiro', '2026-12-09', 'Extrato de Tomate Concentrado - Lata 340g', 2),
    ('Mariana Costa Duarte', 'Barreiro', '2026-12-09', 'Atum Ralado em Óleo Comestível - Lata 170g', 4),

    ('Sebastião Gomes da Silva', 'Barreiro', '2026-12-10', 'Panetone Tradicional com Frutas Cristalizadas - Caixa 400g', 2),
    ('Sebastião Gomes da Silva', 'Barreiro', '2026-12-10', 'Torrada Tradicional Levemente Salgada - Pacote 142g', 3),

    ('Tereza Cristina Almeida', 'Barreiro', '2026-12-10', 'Panetone Tradicional com Frutas - Caixa 500g', 3),
    ('Tereza Cristina Almeida', 'Barreiro', '2026-12-10', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 2),

    ('Beneficiário Anônimo (LGPD)', 'Betim', '2026-12-03', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 1),
    ('Beneficiário Anônimo (LGPD)', 'Betim', '2026-12-03', 'Macarrão Espaguete com Ovos - Pacote 500g', 2),

    ('Centro de Apoio Familiar Jardim Teresópolis', 'Betim', '2026-12-18', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 10),
    ('Centro de Apoio Familiar Jardim Teresópolis', 'Betim', '2026-12-18', 'Macarrão Espaguete com Ovos - Pacote 500g', 20),
    ('Centro de Apoio Familiar Jardim Teresópolis', 'Betim', '2026-12-18', 'Molho de Tomate Tradicional - Sachê 300g', 20),

    ('Centro de Apoio Familiar Jardim Teresópolis', 'Betim', '2026-12-04', 'Macarrão Espaguete com Ovos - Pacote 500g', 15),
    ('Centro de Apoio Familiar Jardim Teresópolis', 'Betim', '2026-12-04', 'Molho de Tomate Tradicional - Sachê 300g', 15),

    ('Casa de Acolhida Recanto da Paz', 'Betim', '2026-12-04', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 5),
    ('Casa de Acolhida Recanto da Paz', 'Betim', '2026-12-04', 'Biscoito Maisena Tradicional - Pacote 350g', 3),
    ('Casa de Acolhida Recanto da Paz', 'Betim', '2026-12-04', 'Achocolatado em Pó - Pacote 400g', 2),

    ('Sandra Regina Carvalho', 'Betim', '2026-12-05', 'Óleo de Girassol Refinado - Garrafa PET 900ml', 3),
    ('Sandra Regina Carvalho', 'Betim', '2026-12-05', 'Proteína Texturizada de Soja Média - Pacote 400g', 3),

    ('Paulo César Nascimento', 'Betim', '2026-12-05', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 2),
    ('Paulo César Nascimento', 'Betim', '2026-12-05', 'Sardinha ao Molho de Tomate - Lata 125g', 4),

    ('Rosângela Aparecida Dias', 'Betim', '2026-12-07', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 2),
    ('Rosângela Aparecida Dias', 'Betim', '2026-12-07', 'Uva-Passa Preta sem Semente - Pacote 200g', 2),
    ('Rosângela Aparecida Dias', 'Betim', '2026-12-07', 'Ameixa Seca sem Caroço - Pacote 150g', 2),

    ('João Batista Mendes', 'Betim', '2026-12-07', 'Macarrão Espaguete com Ovos - Pacote 500g', 4),
    ('João Batista Mendes', 'Betim', '2026-12-07', 'Polpa de Tomate Peneirada - Caixa 520g', 4),

    ('Márcia Regina Teixeira', 'Betim', '2026-12-08', 'Amendoim Torrado e Salgado sem Pele - Pacote 200g', 3),
    ('Márcia Regina Teixeira', 'Betim', '2026-12-08', 'Farofa de Mandioca Temperada Pronta - Pacote 400g', 3),

    ('Edson Luiz Monteiro', 'Betim', '2026-12-08', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 2),
    ('Edson Luiz Monteiro', 'Betim', '2026-12-08', 'Sal Grosso Churrasco Iodado - Pacote 1kg', 2),

    ('Bruna Rafaela Tavares', 'Betim', '2026-12-09', 'Leite Condensado Integral - Caixa 395g', 4),
    ('Bruna Rafaela Tavares', 'Betim', '2026-12-09', 'Creme de Leite UHT - Caixa 200g', 4),

    ('Valdir Antônio Pereira', 'Betim', '2026-12-09', 'Açúcar Refinado Branco - Pacote 1kg', 4),
    ('Valdir Antônio Pereira', 'Betim', '2026-12-09', 'Farinha de Rosca Tradicional - Pacote 500g', 2),

    ('Célia Maria dos Santos', 'Betim', '2026-12-10', 'Macarrão Espaguete com Ovos - Pacote 500g', 4),
    ('Célia Maria dos Santos', 'Betim', '2026-12-10', 'Molho de Tomate Tradicional - Sachê 300g', 4),

    ('Roberto Alves Ferreira', 'Betim', '2026-12-10', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 2),
    ('Roberto Alves Ferreira', 'Betim', '2026-12-10', 'Sardinha ao Molho de Tomate - Lata 125g', 2),

    ('Elaine Cristina Souza', 'Betim', '2026-12-11', 'Macarrão Espaguete com Ovos - Pacote 500g', 3),
    ('Elaine Cristina Souza', 'Betim', '2026-12-11', 'Molho de Tomate Tradicional - Sachê 300g', 3),

    ('Beneficiário Anônimo (LGPD)', 'Contagem', '2026-12-04', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 1),
    ('Beneficiário Anônimo (LGPD)', 'Contagem', '2026-12-04', 'Arroz Branco Tipo 1 - Pacote 5kg', 1),

    ('Instituto Comunitário Nova Contagem', 'Contagem', '2026-12-18', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 12),
    ('Instituto Comunitário Nova Contagem', 'Contagem', '2026-12-18', 'Arroz Branco Tipo 1 - Pacote 5kg', 12),
    ('Instituto Comunitário Nova Contagem', 'Contagem', '2026-12-18', 'Feijão Carioca Tipo 1 - Pacote 1kg', 15),

    ('Instituto Comunitário Nova Contagem', 'Contagem', '2026-12-05', 'Arroz Parboilizado Tipo 1 - Pacote 5kg', 12),
    ('Instituto Comunitário Nova Contagem', 'Contagem', '2026-12-05', 'Feijão Carioca Tipo 1 - Pacote 2kg', 12),

    ('Núcleo Social Petrolândia Unida', 'Contagem', '2026-12-05', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 8),
    ('Núcleo Social Petrolândia Unida', 'Contagem', '2026-12-05', 'Lentilha Seca - Pacote 500g', 10),

    ('Cláudia Ferreira Cardoso', 'Contagem', '2026-12-07', 'Arroz Branco Tipo 1 - Pacote 5kg', 2),
    ('Cláudia Ferreira Cardoso', 'Contagem', '2026-12-07', 'Feijão Carioca Tipo 1 - Pacote 1kg', 4),
    ('Cláudia Ferreira Cardoso', 'Contagem', '2026-12-07', 'Óleo de Soja Refinado - Garrafa PET 900ml', 3),

    ('Roberto Carlos Araújo', 'Contagem', '2026-12-07', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 2),
    ('Roberto Carlos Araújo', 'Contagem', '2026-12-07', 'Feijão Bolinha - Pacote 1kg', 2),
    ('Roberto Carlos Araújo', 'Contagem', '2026-12-07', 'Feijão Jalo - Pacote 1kg', 2),

    ('Eliane Souza Rocha', 'Contagem', '2026-12-08', 'Aveia em Flocos Finos - Caixa 165g', 3),
    ('Eliane Souza Rocha', 'Contagem', '2026-12-08', 'Leite UHT Semidesnatado - Caixa 1 Litro', 5),
    ('Eliane Souza Rocha', 'Contagem', '2026-12-08', 'Lentilha Seca - Pacote 500g', 4),

    ('Valdir José de Almeida', 'Contagem', '2026-12-08', 'Arroz Parboilizado Tipo 1 - Pacote 5kg', 3),
    ('Valdir José de Almeida', 'Contagem', '2026-12-08', 'Feijão Carioca Tipo 1 - Pacote 2kg', 3),

    ('Sônia Maria Pinto', 'Contagem', '2026-12-09', 'Leite UHT Integral - Caixa 1 Litro', 5),
    ('Sônia Maria Pinto', 'Contagem', '2026-12-09', 'Biscoito Água e Sal Tradicional - Pacote 350g', 3),

    ('Marcos Vinícius Correia', 'Contagem', '2026-12-09', 'Macarrão Talharim Ninho - Pacote 500g', 3),
    ('Marcos Vinícius Correia', 'Contagem', '2026-12-09', 'Milho Verde em Conserva - Lata 170g', 3),
    ('Marcos Vinícius Correia', 'Contagem', '2026-12-09', 'Ervilha em Conserva - Lata 170g', 3),

    ('Felipe Augusto Silveira', 'Contagem', '2026-12-10', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 2),
    ('Felipe Augusto Silveira', 'Contagem', '2026-12-10', 'Arroz Branco Tipo 1 - Pacote 5kg', 2),

    ('Raimunda Nonata Lima', 'Contagem', '2026-12-10', 'Cesta Básica Compacta Alimentos (10 itens) - Fardo 12kg', 2),
    ('Raimunda Nonata Lima', 'Contagem', '2026-12-10', 'Feijão Carioca Tipo 1 - Pacote 1kg', 5),

    ('José Geraldo Martins', 'Contagem', '2026-12-11', 'Massa Seca Direto ao Forno para Lasanha - Caixa 500g', 2),
    ('José Geraldo Martins', 'Contagem', '2026-12-11', 'Massa Seca para Canelone - Caixa 500g', 2),

    ('Patrícia Helena Gomes', 'Contagem', '2026-12-11', 'Arroz Parboilizado Tipo 1 - Pacote 5kg', 2),
    ('Patrícia Helena Gomes', 'Contagem', '2026-12-11', 'Feijão Carioca Tipo 1 - Pacote 2kg', 2),

    ('Antônio Carlos Rodrigues', 'Contagem', '2026-12-12', 'Arroz Branco Tipo 1 - Pacote 5kg', 2),
    ('Antônio Carlos Rodrigues', 'Contagem', '2026-12-12', 'Feijão Carioca Tipo 1 - Pacote 1kg', 4),

    ('Beneficiário Anônimo (LGPD)', 'Coração Eucarístico', '2026-12-05', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 1),
    ('Beneficiário Anônimo (LGPD)', 'Coração Eucarístico', '2026-12-05', 'Panetone Tradicional com Frutas Cristalizadas - Caixa 400g', 1),

    ('Associação Comunitária Cabana Solidária', 'Coração Eucarístico', '2026-12-19', 'Cesta Natalina Família (Panetone, Enlatados e Grãos) - Caixa 10kg', 12),
    ('Associação Comunitária Cabana Solidária', 'Coração Eucarístico', '2026-12-19', 'Panetone Tradicional com Frutas Cristalizadas - Caixa 400g', 15),
    ('Associação Comunitária Cabana Solidária', 'Coração Eucarístico', '2026-12-19', 'Leite UHT Integral - Caixa 1 Litro', 24),

    ('Associação Comunitária Cabana Solidária', 'Coração Eucarístico', '2026-12-07', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 12),
    ('Associação Comunitária Cabana Solidária', 'Coração Eucarístico', '2026-12-07', 'Arroz Branco Tipo 1 - Pacote 5kg', 15),
    ('Associação Comunitária Cabana Solidária', 'Coração Eucarístico', '2026-12-07', 'Feijão Preto Tipo 1 - Pacote 2kg', 12),

    ('Centro Social Dom Cabral e Região', 'Coração Eucarístico', '2026-12-07', 'Leite em Pó Integral Instantâneo - Pacote 400g', 20),
    ('Centro Social Dom Cabral e Região', 'Coração Eucarístico', '2026-12-07', 'Seleta de Legumes em Conserva - Lata 170g', 15),
    ('Centro Social Dom Cabral e Região', 'Coração Eucarístico', '2026-12-07', 'Panetone com Gotas de Chocolate - Caixa 400g', 10),

    ('Antônio Marcos Pereira', 'Coração Eucarístico', '2026-12-08', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 2),
    ('Antônio Marcos Pereira', 'Coração Eucarístico', '2026-12-08', 'Óleo de Soja Refinado - Garrafa PET 900ml', 2),
    ('Antônio Marcos Pereira', 'Coração Eucarístico', '2026-12-08', 'Farinha de Milho Flocada (Flocão) - Pacote 500g', 3),

    ('Terezinha de Jesus Gomes', 'Coração Eucarístico', '2026-12-08', 'Leite em Pó Desnatado - Lata 300g', 3),
    ('Terezinha de Jesus Gomes', 'Coração Eucarístico', '2026-12-08', 'Adoçante Líquido Dietético - Frasco 100ml', 3),
    ('Terezinha de Jesus Gomes', 'Coração Eucarístico', '2026-12-08', 'Biscoito Maisena Zero Açúcar (Diet) - Pacote 150g', 4),

    ('Flávio Henrique Lima', 'Coração Eucarístico', '2026-12-09', 'Arroz Branco Tipo 1 - Pacote 1kg', 4),
    ('Flávio Henrique Lima', 'Coração Eucarístico', '2026-12-09', 'Feijão Carioca Tipo 1 - Pacote 1kg', 5),
    ('Flávio Henrique Lima', 'Coração Eucarístico', '2026-12-09', 'Café Torrado e Moído Tradicional - Pacote 500g', 3),

    ('Natália Gomes Oliveira', 'Coração Eucarístico', '2026-12-09', 'Biscoito Recheado Sabor Chocolate - Pacote 130g', 10),
    ('Natália Gomes Oliveira', 'Coração Eucarístico', '2026-12-09', 'Barra de Cereais Castanha e Chocolate - Caixa com 3 unidades', 8),
    ('Natália Gomes Oliveira', 'Coração Eucarístico', '2026-12-09', 'Chocolate ao Leite em Barra - Tablete 90g', 8),

    ('Leonardo Silva Martins', 'Coração Eucarístico', '2026-12-10', 'Água Mineral Natural sem Gás - Garrafa 1,5 Litro', 8),
    ('Leonardo Silva Martins', 'Coração Eucarístico', '2026-12-10', 'Água de Coco Integral Esterilizada - Caixa 1 Litro', 4),
    ('Leonardo Silva Martins', 'Coração Eucarístico', '2026-12-10', 'Leite UHT Integral Zero Lactose - Caixa 1 Litro', 4),

    ('Carolina Andrade Dias', 'Coração Eucarístico', '2026-12-10', 'Lentilha Seca - Pacote 500g', 10),
    ('Carolina Andrade Dias', 'Coração Eucarístico', '2026-12-10', 'Grão-de-Bico Seco - Pacote 500g', 10),
    ('Carolina Andrade Dias', 'Coração Eucarístico', '2026-12-10', 'Sardinha em Óleo Comestível - Lata 125g', 4),

    ('Henrique César Barbosa', 'Coração Eucarístico', '2026-12-11', 'Macarrão Espaguete com Ovos - Pacote 500g', 3),
    ('Henrique César Barbosa', 'Coração Eucarístico', '2026-12-11', 'Molho de Tomate Tradicional - Sachê 300g', 3),
    ('Henrique César Barbosa', 'Coração Eucarístico', '2026-12-11', 'Orégano Desidratado - Pacote 50g', 2),

    ('Amanda Ferreira Nascimento', 'Coração Eucarístico', '2026-12-11', 'Arroz Arbóreo para Risoto - Pacote 1kg', 2),
    ('Amanda Ferreira Nascimento', 'Coração Eucarístico', '2026-12-11', 'Azeite de Oliva Extra Virgem - Vidro 500ml', 2),
    ('Amanda Ferreira Nascimento', 'Coração Eucarístico', '2026-12-11', 'Palmito Pupunha em Rodelas - Vidro 300g', 2),
    ('Amanda Ferreira Nascimento', 'Coração Eucarístico', '2026-12-11', 'Ervilha Seca Partida - Pacote 500g', 3),

    ('Vinícius Souza Teixeira', 'Coração Eucarístico', '2026-12-12', 'Fermento Químico em Pó para Bolos - Pote 100g', 10),
    ('Vinícius Souza Teixeira', 'Coração Eucarístico', '2026-12-12', 'Azeitona Verde com Caroço - Sachê 120g', 4),
    ('Vinícius Souza Teixeira', 'Coração Eucarístico', '2026-12-12', 'Batata Palha Tradicional - Pacote 100g', 4),

    ('Simone Alves Moreira', 'Coração Eucarístico', '2026-12-12', 'Macarrão Parafuso (Fusilli) - Pacote 500g', 4),
    ('Simone Alves Moreira', 'Coração Eucarístico', '2026-12-12', 'Macarrão Instantâneo Sabor Galinha - Pacote 85g', 6),
    ('Simone Alves Moreira', 'Coração Eucarístico', '2026-12-12', 'Macarrão Instantâneo Sabor Carne - Pacote 85g', 6),

    ('Rodrigo Batista Rocha', 'Coração Eucarístico', '2026-12-14', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 2),
    ('Rodrigo Batista Rocha', 'Coração Eucarístico', '2026-12-14', 'Pêssego em Calda Metades - Lata 450g', 2),

    ('Luciana Ferreira Costa', 'Coração Eucarístico', '2026-12-14', 'Macarrão Ave Maria para Sopa - Pacote 500g', 3),
    ('Luciana Ferreira Costa', 'Coração Eucarístico', '2026-12-14', 'Sopa Desidratada de Legumes com Macarrão - Pacote 65g', 4),

    ('Marcelo Dias Carvalho', 'Coração Eucarístico', '2026-12-15', 'Cesta Natalina Família (Panetone, Enlatados e Grãos) - Caixa 10kg', 2),
    ('Marcelo Dias Carvalho', 'Coração Eucarístico', '2026-12-15', 'Panetone Tradicional com Frutas - Caixa 500g', 2),

    ('Beneficiário Anônimo (LGPD)', 'Lourdes', '2026-12-07', 'Arroz Branco Tipo 1 - Pacote 2kg', 1),
    ('Beneficiário Anônimo (LGPD)', 'Lourdes', '2026-12-07', 'Feijão Carioca Tipo 1 - Pacote 1kg', 1),

    ('Obra Social Aglomerado da Serra', 'Lourdes', '2026-12-19', 'Macarrão Espaguete de Sêmola - Pacote 1kg', 8),
    ('Obra Social Aglomerado da Serra', 'Lourdes', '2026-12-19', 'Extrato de Tomate Concentrado - Lata 340g', 10),
    ('Obra Social Aglomerado da Serra', 'Lourdes', '2026-12-19', 'Vinagre de Álcool Colorido - Garrafa 750ml', 6),

    ('Obra Social Aglomerado da Serra', 'Lourdes', '2026-12-08', 'Néctar de Uva Integral - Caixa 1 Litro', 5),
    ('Obra Social Aglomerado da Serra', 'Lourdes', '2026-12-08', 'Panetone Recheado Trufado - Caixa 500g', 3),

    ('Casa de Apoio Morro das Pedras', 'Lourdes', '2026-12-08', 'Leite UHT Integral Zero Lactose - Caixa 1 Litro', 12),
    ('Casa de Apoio Morro das Pedras', 'Lourdes', '2026-12-08', 'Biscoito Maisena Zero Açúcar (Diet) - Pacote 150g', 10),

    ('José Carlos Ferreira da Silva', 'Lourdes', '2026-12-09', 'Arroz Branco Tipo 1 - Pacote 2kg', 2),
    ('José Carlos Ferreira da Silva', 'Lourdes', '2026-12-09', 'Feijão Carioca Tipo 1 - Pacote 1kg', 2),
    ('José Carlos Ferreira da Silva', 'Lourdes', '2026-12-09', 'Açúcar Cristal Especial - Pacote 2kg', 3),

    ('Ana Paula Souza Santos', 'Lourdes', '2026-12-09', 'Arroz Integral Tipo 1 - Pacote 1kg', 2),
    ('Ana Paula Souza Santos', 'Lourdes', '2026-12-09', 'Arroz Negro Integral - Pacote 500g', 2),
    ('Ana Paula Souza Santos', 'Lourdes', '2026-12-09', 'Granola Tradicional com Castanhas e Passas - Pacote 250g', 2),

    ('Francisca das Chagas Lima', 'Lourdes', '2026-12-10', 'Suplemento Nutricional Adulto Sabor Baunilha - Lata 400g', 6),
    ('Francisca das Chagas Lima', 'Lourdes', '2026-12-10', 'Chá de Camomila em Sachês - Caixa com 15 unidades', 2),

    ('Raimundo Nonato Costa', 'Lourdes', '2026-12-10', 'Café Solúvel Granulado - Vidro 100g', 2),
    ('Raimundo Nonato Costa', 'Lourdes', '2026-12-10', 'Chá Mate Tostado a Granel - Caixa 250g', 2),

    ('Aline Cristina Ribeiro', 'Lourdes', '2026-12-11', 'Achocolatado em Pó - Pacote 400g', 2),
    ('Aline Cristina Ribeiro', 'Lourdes', '2026-12-11', 'Biscoito Maisena Tradicional - Pacote 350g', 3),

    ('Sabrina Helena Lopes', 'Lourdes', '2026-12-11', 'Biscoito Tipo Maria - Pacote 350g', 3),
    ('Sabrina Helena Lopes', 'Lourdes', '2026-12-11', 'Geleia de Morango - Vidro 230g', 2),

    ('Gustavo Henrique Alves', 'Lourdes', '2026-12-12', 'Óleo Composto de Soja e Oliva - Lata 500ml', 2),
    ('Gustavo Henrique Alves', 'Lourdes', '2026-12-12', 'Açúcar Demerara - Pacote 1kg', 2),

    ('Bianca Cristina Rocha', 'Lourdes', '2026-12-12', 'Leite UHT Integral Zero Lactose - Caixa 1 Litro', 6),
    ('Bianca Cristina Rocha', 'Lourdes', '2026-12-12', 'Torrada Tradicional Levemente Salgada - Pacote 142g', 3),

    ('Rafael Henrique Coelho', 'Lourdes', '2026-12-14', 'Suplemento Nutricional Adulto Sabor Baunilha - Lata 400g', 3),
    ('Rafael Henrique Coelho', 'Lourdes', '2026-12-14', 'Macarrão Espaguete de Sêmola - Pacote 1kg', 3),

    ('Camila Fernanda Matos', 'Lourdes', '2026-12-14', 'Panetone com Gotas de Chocolate - Caixa 400g', 2),
    ('Camila Fernanda Matos', 'Lourdes', '2026-12-14', 'Néctar de Uva Integral - Caixa 1 Litro', 2),

    ('Priscila Alves Guimarães', 'Lourdes', '2026-12-15', 'Extrato de Tomate Concentrado - Lata 340g', 3),
    ('Priscila Alves Guimarães', 'Lourdes', '2026-12-15', 'Vinagre de Álcool Colorido - Garrafa 750ml', 2),

    ('Daniela Souza Neves', 'Lourdes', '2026-12-15', 'Biscoito Maisena Zero Açúcar (Diet) - Pacote 150g', 6),
    ('Daniela Souza Neves', 'Lourdes', '2026-12-15', 'Panetone Recheado Trufado - Caixa 500g', 2),

    ('Beneficiário Anônimo (LGPD)', 'São Gabriel', '2026-12-09', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 1),
    ('Beneficiário Anônimo (LGPD)', 'São Gabriel', '2026-12-09', 'Óleo de Soja Refinado - Garrafa PET 900ml', 2),

    ('Centro Comunitário São Gabriel', 'São Gabriel', '2026-12-19', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 10),
    ('Centro Comunitário São Gabriel', 'São Gabriel', '2026-12-19', 'Arroz Parboilizado Tipo 1 - Pacote 5kg', 10),
    ('Centro Comunitário São Gabriel', 'São Gabriel', '2026-12-19', 'Feijão Carioca Tipo 1 - Pacote 2kg', 10),

    ('Centro Comunitário São Gabriel', 'São Gabriel', '2026-12-10', 'Açúcar Cristal Especial - Pacote 5kg', 10),
    ('Centro Comunitário São Gabriel', 'São Gabriel', '2026-12-10', 'Óleo de Soja Refinado - Garrafa PET 900ml', 15),
    ('Centro Comunitário São Gabriel', 'São Gabriel', '2026-12-10', 'Sal Refinado Iodado - Pacote 1kg', 6),

    ('Lúcia Helena Rodrigues', 'São Gabriel', '2026-12-10', 'Néctar de Laranja Integral - Caixa 1 Litro', 6),
    ('Lúcia Helena Rodrigues', 'São Gabriel', '2026-12-10', 'Biscoito Salgado Integral - Pacote 350g', 3),

    ('Sebastião Alves Moreira', 'São Gabriel', '2026-12-11', 'Café Torrado e Moído Tradicional - Pacote 500g', 2),
    ('Sebastião Alves Moreira', 'São Gabriel', '2026-12-11', 'Leite em Pó Integral Instantâneo - Pacote 400g', 3),
    ('Sebastião Alves Moreira', 'São Gabriel', '2026-12-11', 'Biscoito de Polvilho Tradicional - Pacote 100g', 3),

    ('Marlene dos Santos Silva', 'São Gabriel', '2026-12-11', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 2),
    ('Marlene dos Santos Silva', 'São Gabriel', '2026-12-11', 'Arroz Branco Tipo 1 - Pacote 2kg', 2),
    ('Marlene dos Santos Silva', 'São Gabriel', '2026-12-11', 'Feijão Preto Tipo 1 - Pacote 1kg', 2),

    ('Reginaldo Pereira Lopes', 'São Gabriel', '2026-12-12', 'Feijão Fradinho - Pacote 1kg', 2),
    ('Reginaldo Pereira Lopes', 'São Gabriel', '2026-12-12', 'Farinha de Mandioca Torrada - Pacote 1kg', 2),
    ('Reginaldo Pereira Lopes', 'São Gabriel', '2026-12-12', 'Tempero Completo Alho e Sal - Pote 300g', 4),

    ('Simone Cristina Azevedo', 'São Gabriel', '2026-12-12', 'Cereal Infantil de Arroz e Aveia - Lata 400g', 3),
    ('Simone Cristina Azevedo', 'São Gabriel', '2026-12-12', 'Farinha Láctea Tradicional - Pacote 210g', 3),
    ('Simone Cristina Azevedo', 'São Gabriel', '2026-12-12', 'Purê Infantil de Maçã e Banana - Pote 115g', 4),

    ('Fábio Júnior da Costa', 'São Gabriel', '2026-12-14', 'Polvilho Azedo - Pacote 500g', 2),
    ('Fábio Júnior da Costa', 'São Gabriel', '2026-12-14', 'Goma de Tapioca Hidratada - Pacote 500g', 2),
    ('Fábio Júnior da Costa', 'São Gabriel', '2026-12-14', 'Coco Ralado Seco sem Açúcar - Pacote 100g', 3),
    ('Fábio Júnior da Costa', 'São Gabriel', '2026-12-14', 'Leite de Coco Tradicional - Vidro 200ml', 3),

    ('Denise Aparecida Castro', 'São Gabriel', '2026-12-14', 'Bebida Vegetal de Soja Original - Caixa 1 Litro', 3),
    ('Denise Aparecida Castro', 'São Gabriel', '2026-12-14', 'Macarrão de Arroz Espaguete Sem Glúten - Pacote 500g', 2),
    ('Denise Aparecida Castro', 'São Gabriel', '2026-12-14', 'Semente de Chia em Grãos - Pacote 200g', 2),

    ('Ronaldo César Faria', 'São Gabriel', '2026-12-15', 'Macarrão Espaguete com Ovos - Pacote 500g', 4),
    ('Ronaldo César Faria', 'São Gabriel', '2026-12-15', 'Macarrão Penne Rigate - Pacote 500g', 3),
    ('Ronaldo César Faria', 'São Gabriel', '2026-12-15', 'Molho de Tomate Manjericão - Sachê 300g', 3),

    ('Silvia Helena Pacheco', 'São Gabriel', '2026-12-15', 'Salsicha Tradicional em Conserva - Lata 180g', 4),
    ('Silvia Helena Pacheco', 'São Gabriel', '2026-12-15', 'Maionese Tradicional - Sachê 200g', 3),
    ('Silvia Helena Pacheco', 'São Gabriel', '2026-12-15', 'Suco Concentrado de Caju - Garrafa 500ml', 2),

    ('Leandro Augusto Dias', 'São Gabriel', '2026-12-16', 'Refresco em Pó Adoçado Sabor Laranja - Sachê 25g', 15),
    ('Leandro Augusto Dias', 'São Gabriel', '2026-12-16', 'Gelatina em Pó Sabor Morango - Caixa 20g', 6),
    ('Leandro Augusto Dias', 'São Gabriel', '2026-12-16', 'Pó para Preparo de Pudim Sabor Baunilha - Caixa 50g', 5),

    ('Mônica Cristina Peixoto', 'São Gabriel', '2026-12-16', 'Panetone com Gotas de Chocolate - Caixa 400g', 3),
    ('Mônica Cristina Peixoto', 'São Gabriel', '2026-12-16', 'Cacau em Pó 50% - Caixa 200g', 2),

    ('Wagner Luiz Siqueira', 'São Gabriel', '2026-12-17', 'Cesta Básica Padrão Alimentos (15 itens) - Fardo 18kg', 2),
    ('Wagner Luiz Siqueira', 'São Gabriel', '2026-12-17', 'Açúcar Cristal Especial - Pacote 5kg', 2),

    ('Beneficiário Anônimo (LGPD)', 'Poços de Caldas', '2026-12-08', 'Fubá de Milho Mimoso - Pacote 1kg', 1),
    ('Beneficiário Anônimo (LGPD)', 'Poços de Caldas', '2026-12-08', 'Café Torrado e Moído Extra Forte - Pacote 250g', 1),

    ('Associação Beneficente Jardim Kennedy', 'Poços de Caldas', '2026-12-19', 'Cesta Natalina Família (Panetone, Enlatados e Grãos) - Caixa 10kg', 2),
    ('Associação Beneficente Jardim Kennedy', 'Poços de Caldas', '2026-12-19', 'Composto Lácteo com Vitaminas e Ferro - Lata 400g', 6),

    ('Associação Beneficente Jardim Kennedy', 'Poços de Caldas', '2026-12-11', 'Fórmula Infantil de Partida (0 a 6 meses) - Lata 400g', 5),
    ('Associação Beneficente Jardim Kennedy', 'Poços de Caldas', '2026-12-11', 'Fórmula Infantil de Seguimento (6 a 12 meses) - Lata 400g', 5),

    ('Lar Comunitário Vila Togni', 'Poços de Caldas', '2026-12-11', 'Suplemento Nutricional Adulto Sabor Baunilha - Lata 400g', 6),
    ('Lar Comunitário Vila Togni', 'Poços de Caldas', '2026-12-11', 'Leite UHT Desnatado - Caixa 1 Litro', 4),

    ('Neuza Aparecida Freitas', 'Poços de Caldas', '2026-12-12', 'Farelo de Aveia - Caixa 165g', 2),
    ('Neuza Aparecida Freitas', 'Poços de Caldas', '2026-12-12', 'Rosquinha Doce de Coco - Pacote 300g', 2),

    ('Benedito Antônio Borges', 'Poços de Caldas', '2026-12-12', 'Mistura para Cappuccino Tradicional em Pó - Pote 200g', 2),
    ('Benedito Antônio Borges', 'Poços de Caldas', '2026-12-12', 'Goiabada Cascão em Barra - Pacote 300g', 2),

    ('Luciana Helena Machado', 'Poços de Caldas', '2026-12-14', 'Composto Lácteo com Vitaminas e Ferro - Lata 400g', 4),
    ('Luciana Helena Machado', 'Poços de Caldas', '2026-12-14', 'Rosquinha Doce de Coco - Pacote 300g', 2),

    ('José Maria da Conceição', 'Poços de Caldas', '2026-12-14', 'Fubá de Milho Mimoso - Pacote 1kg', 2),
    ('José Maria da Conceição', 'Poços de Caldas', '2026-12-14', 'Café Torrado e Moído Extra Forte - Pacote 250g', 2),

    ('Aparecida de Fátima Ramos', 'Poços de Caldas', '2026-12-15', 'Azeite de Oliva Extra Virgem - Vidro 500ml', 2),
    ('Aparecida de Fátima Ramos', 'Poços de Caldas', '2026-12-15', 'Leite UHT Desnatado - Caixa 1 Litro', 2),

    ('Antônio Carlos Magalhães', 'Poços de Caldas', '2026-12-15', 'Ketchup Tradicional - Frasco 400g', 2),
    ('Antônio Carlos Magalhães', 'Poços de Caldas', '2026-12-15', 'Molho de Soja (Shoyu) Tradicional - Frasco 150ml', 2),

    ('Helena Maria de Lourdes', 'Poços de Caldas', '2026-12-16', 'Fórmula Infantil de Partida (0 a 6 meses) - Lata 400g', 3),
    ('Helena Maria de Lourdes', 'Poços de Caldas', '2026-12-16', 'Fórmula Infantil de Seguimento (6 a 12 meses) - Lata 400g', 3),

    ('Francisco das Chagas Neto', 'Poços de Caldas', '2026-12-16', 'Suplemento Nutricional Adulto Sabor Baunilha - Lata 400g', 2),
    ('Francisco das Chagas Neto', 'Poços de Caldas', '2026-12-16', 'Cesta Natalina Família (Panetone, Enlatados e Grãos) - Caixa 10kg', 1),

    ('Beneficiário Anônimo (LGPD)', 'Serro', '2026-12-10', 'Farinha de Mandioca Branca Fina - Pacote 1kg', 1),
    ('Beneficiário Anônimo (LGPD)', 'Serro', '2026-12-10', 'Café Torrado e Moído Tradicional - Pacote 500g', 1),

    ('Obra Social Vale do Jequitinhonha - Serro', 'Serro', '2026-12-12', 'Farinha de Mandioca Branca Fina - Pacote 1kg', 2),
    ('Obra Social Vale do Jequitinhonha - Serro', 'Serro', '2026-12-12', 'Café Torrado e Moído Tradicional - Pacote 500g', 2),
    ('Obra Social Vale do Jequitinhonha - Serro', 'Serro', '2026-12-12', 'Caldo de Galinha em Tabletes - Caixa com 6 cubos (57g)', 4),

    ('Vicente de Paula Vieira', 'Serro', '2026-12-14', 'Açúcar Mascavo Integral - Pacote 1kg', 2),
    ('Vicente de Paula Vieira', 'Serro', '2026-12-14', 'Vinagre de Maçã - Garrafa 750ml', 2),

    ('Conceição Aparecida Duarte', 'Serro', '2026-12-14', 'Milho para Pipoca Tipo 1 - Pacote 500g', 2),
    ('Conceição Aparecida Duarte', 'Serro', '2026-12-14', 'Milho Branco para Canjica - Pacote 500g', 2),

    ('Joaquim Ferreira Neto', 'Serro', '2026-12-15', 'Doce de Leite Pastoso Tradicional - Pote 400g', 2),
    ('Joaquim Ferreira Neto', 'Serro', '2026-12-15', 'Paçoca de Amendoim Rolha - Pote 200g', 2),

    ('Willian César Cardoso', 'Serro', '2026-12-15', 'Colorau (Urucum) Moído - Pacote 100g', 3),
    ('Willian César Cardoso', 'Serro', '2026-12-15', 'Caldo de Galinha em Tabletes - Caixa com 6 cubos (57g)', 2),

    ('Maria Aparecida Pimenta', 'Serro', '2026-12-16', 'Milho para Pipoca Tipo 1 - Pacote 500g', 2),
    ('Maria Aparecida Pimenta', 'Serro', '2026-12-16', 'Milho Branco para Canjica - Pacote 500g', 2),

    ('José Raimundo Queiroz', 'Serro', '2026-12-16', 'Doce de Leite Pastoso Tradicional - Pote 400g', 1),
    ('José Raimundo Queiroz', 'Serro', '2026-12-16', 'Paçoca de Amendoim Rolha - Pote 200g', 1)

) AS dados(nome_receptor, nome_campus, data_entrega, descricao_item, quantidade)

JOIN receptor AS tabela_receptor
    ON tabela_receptor.nome = dados.nome_receptor

JOIN campus_pastoral AS tabela_campus
    ON tabela_campus.nome_campus = dados.nome_campus

JOIN distribuicao AS tabela_distribuicao
    ON tabela_distribuicao.id_receptor = tabela_receptor.id
    AND tabela_distribuicao.id_campus = tabela_campus.id
    AND tabela_distribuicao.data_entrega = dados.data_entrega::DATE

JOIN item AS tabela_item
    ON tabela_item.descricao = dados.descricao_item;