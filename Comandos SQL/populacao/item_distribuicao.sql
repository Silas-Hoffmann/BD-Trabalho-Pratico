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