USE gamestation;
-- Cenário 1: foram contratados 5 funcionários para melhor atender as necessidades da GameStation. --
-- Focamos na excelência em suas habilidades e trabalho em equipe. --
-- Cada funcionário/a foi escolhido a dedo para reafirmar e manter a fama de excelência em serviços da GameStation 

 INSERT INTO FUNCIONARIO (id_funcionario, nome, cargo, salario) VALUES
(1, 'Paulo Silva', 'Atendente', 1850.00), -- identificador do funcionário, nome, cargo na empresa, salário que recebe mensalmente. 
(2, 'Paula Carvalho', 'Suporte Técnico', 2500.00),  -- identificador do funcionário, nome, cargo na empresa, salário que recebe mensalmente.
(3, 'Diogo Rocha', 'Operador de Caixa', 1850.00),  -- identificador do funcionário, nome, cargo na empresa, salário que recebe mensalmente.
(4, 'Clarisse Cordeiro', 'Administrador', 3500.00 ),  -- identificador do funcionário, nome, cargo na empresa, salário que recebe mensalmente.
(5, 'João Victor', 'Auxiliar de Serviços Gerais', 1750.00);  -- identificador do funcionário, nome, cargo na empresa, salário que recebe mensalmente.

-- cenário 2:
-- Antes de Abrir as lojas, precisamos organizar os computadores e reabastecer o estoque
-- A fim de garantir pleno funcionamento da GameStation

INSERT INTO COMPUTADOR (id_pc, apelido, valor_hora, status_pc) VALUES 
(1, 'PC-01', 5.00, 'DISPONIVEL'  ), -- identificador do computador, "apelido" (numeração para identificar o pc), valor por hora utilizada, status de funcionamento do pc.
(2, 'PC-02', 5.00, 'DISPONIVEL' ), -- identificador do computador, "apelido" (numeração para identificar o pc), valor por hora utilizada, status de funcionamento do pc.
(3, 'PC-03', 5.00, 'MANUTENCAO'), -- identificador do computador, "apelido" (numeração para identificar o pc), valor por hora utilizada, status de funcionamento do pc.
(4,'PC-04', 5.00, 'DISPONIVEL'), -- identificador do computador, "apelido" (numeração para identificar o pc), valor por hora utilizada, status de funcionamento do pc.
(5,'PC-05', 5.00, 'DISPONIVEL'); -- identificador do computador, "apelido" (numeração para identificar o pc), valor por hora utilizada, status de funcionamento do pc.

INSERT INTO PRODUTO (id_produto, nome, preco, estoque) VALUES
(1,'Coca-cola', 4.50, 50), -- identificador do produto, nome do produto, valor do produto (unidade), quantidade.
(2,'Coxinha', 2.50, 40), -- identificador do produto, nome do produto, valor do produto (unidade), quantidade.
(3,'Pastel', 2.50, 35), -- identificador do produto, nome do produto, valor do produto (unidade), quantidade.
(4, 'Água', 2.00, 70), -- identificador do produto, nome do produto, valor do produto (unidade), quantidade.
(5, 'Bolo de chocolate', 5.00, 20); -- identificador do produto, nome do produto, valor do produto (unidade), quantidade.

-- Cenário 3:
-- Após confirmar o pleno funcionamento dos produtos ofertados a GameStation está pronta para abrir suas portas
-- Uma vez aberto, a loja está preparada para cadastrar seus primeiros clientes

INSERT INTO CLIENTE(id_cliente, nome, cpf, data_cadastro) VALUES
(1, 'Daniel Vorcaro', '12345678799', '2026-11-26' ), -- identificador do cliuente, CPF do cliente, data do cadastro do cliente.
(2, 'Kevin Mitnick','09876543210', '2026-11-25' ), -- identificador do cliuente, CPF do cliente, data do cadastro do cliente.
(3, 'Albert Gonzalez','12457801231', '2026-11-26' ), -- identificador do cliuente, CPF do cliente, data do cadastro do cliente.
(4, 'Adrian Lamo', '13141516171', '2026-11-25' ), -- identificador do cliuente, CPF do cliente, data do cadastro do cliente.
(5, 'Gary McKinnon', '23456189114', '2026-11-19' ); -- identificador do cliuente, CPF do cliente, data do cadastro do cliente.

-- Cenário 4: 
-- Agora que está tudo pronto para o pleno funcionamento e os clientes ja estão cadastrados, 
-- podemos iniciar as tarefas da GameStation

INSERT INTO SESSAO(id_sessao, id_cliente, id_pc, id_funcionario, minutos) VALUES
(1, 5, 4, 1, 360 ), --identificador da sessão, identificador do cliente, identificador do computador, identificador do funcionário, minutos de uso.
(2, 2, 2, 1, 90 ), --identificador da sessão, identificador do cliente, identificador do computador, identificador do funcionário, minutos de uso.
(3, 3, 1, 1, 240 ), --identificador da sessão, identificador do cliente, identificador do computador, identificador do funcionário, minutos de uso.
(4, 4, 5, 1, 60 ), --identificador da sessão, identificador do cliente, identificador do computador, identificador do funcionário, minutos de uso.
(5, 1, 5, 1, 240 ); --identificador da sessão, identificador do cliente, identificador do computador, identificador do funcionário, minutos de uso.

INSERT INTO MANUTENCAO_PC(id_manutencao, id_funcionario, id_pc, descricao, custo) VALUES
(1, 2, 3, 'problema na placa de video, precisou trocar', 5200.00 ), -- identificador da manutenção, identificador do funcionárioo, identificador do computador, 
 -- a descrição da manutenção, custo da manutenção.
(2, 2, 1, 'preventiva e limpeza', 00.00),  -- identificador da manutenção, identificador do funcionárioo, identificador do computador, 
 -- a descrição da manutenção, custo da manutenção.
(3, 2, 2, 'preventiva e limpeza', 00.00),  -- identificador da manutenção, identificador do funcionárioo, identificador do computador, 
 -- a descrição da manutenção, custo da manutenção.
(4, 2, 4, 'preventiva e limpeza', 00.00), -- identificador da manutenção, identificador do funcionárioo, identificador do computador, 
 -- a descrição da manutenção, custo da manutenção.
(5, 2, 5, 'preventiva e limpeza', 00.00); -- identificador da manutenção, identificador do funcionárioo, identificador do computador, 
 -- a descrição da manutenção, custo da manutenção.

-- Cenário 5: Durante as sessões, os clientes fizeram compras de alimentos e bebidas
INSERT INTO VENDA(id_venda, id_cliente, id_funcionario, forma_pagamento) VALUES
(1, 1, 3,  'DINHEIRO'), -- identificador da venda, identificador do cliente, identificador do funcionário que atendeu a pessoa, forma ao qual pagou a compra.
(2, 2, 3, 'PIX'), -- identificador da venda, identificador do cliente, identificador do funcionário que atendeu a pessoa, forma ao qual pagou a compra.
(3, 3, 3, 'DINHEIRO'), -- identificador da venda, identificador do cliente, identificador do funcionário que atendeu a pessoa, forma ao qual pagou a compra.
(4, 4, 3, 'PIX'), -- identificador da venda, identificador do cliente, identificador do funcionário que atendeu a pessoa, forma ao qual pagou a compra.
(5, 5, 3, 'DINHEIRO'); -- identificador da venda, identificador do cliente, identificador do funcionário que atendeu a pessoa, forma ao qual pagou a compra.

INSERT INTO ITEM_VENDA(id_item, id_venda, id_produto, quantidade) VALUES 
(1, 1, 5, 4 ), -- identificador do item da venda, identificador da venda, identificador do produto comprado, quantidade do produto comprado.
(2, 1, 1, 2 ), -- identificador do item da venda, identificador da venda, identificador do produto comprado, quantidade do produto comprado.
(3, 2, 5, 2 ), -- identificador do item da venda, identificador da venda, identificador do produto comprado, quantidade do produto comprado.
(4, 2, 1, 2 ), -- identificador do item da venda, identificador da venda, identificador do produto comprado, quantidade do produto comprado.
(5, 3, 5, 1), -- identificador do item da venda, identificador da venda, identificador do produto comprado, quantidade do produto comprado.
(6, 3, 1, 1), -- identificador do item da venda, identificador da venda, identificador do produto comprado, quantidade do produto comprado.
(7, 4, 2, 2), -- identificador do item da venda, identificador da venda, identificador do produto comprado, quantidade do produto comprado.
(8, 4, 1, 1), -- identificador do item da venda, identificador da venda, identificador do produto comprado, quantidade do produto comprado.
(9, 5, 5, 2), -- identificador do item da venda, identificador da venda, identificador do produto comprado, quantidade do produto comprado.
(10, 5, 1, 2); -- identificador do item da venda, identificador da venda, identificador do produto comprado, quantidade do produto comprado.
