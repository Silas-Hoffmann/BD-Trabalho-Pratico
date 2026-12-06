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