USE verdy_express;

INSERT INTO Endereco
(id_endereco, rua, numero, bairro, cep, complemento)
VALUES
(1, 'Rua das Flores', '120', 'Centro', '11750000', 'Sala 1'),
(2, 'Rua Brasil', '250', 'Belas Artes', '11750001', NULL),
(3, 'Avenida São Paulo', '500', 'Centro', '11750002', 'Loja 2'),
(4, 'Rua das Palmeiras', '80', 'Ribamar', '11750003', NULL),
(5, 'Rua Paraná', '310', 'Oásis', '11750004', 'Casa');

INSERT INTO Loja
(id_loja, razao_social, nome_fantasia, cnpj, email, senha, telefone, fk_endereco, statu)
VALUES
(1, 'Doces e Sabores LTDA', 'Doce Mania', '12345678000190', 'doce@email.com', 'teste123', '13999990001', 1, TRUE),
(2, 'Padaria Central LTDA', 'Padaria Central', '23456789000191', 'padaria@email.com', 'teste123', '13999990002', 3, TRUE),
(3, 'Confeitaria Especial LTDA', 'Confeitaria Bela', '34567890000192', 'bela@email.com', 'teste123', '13999990003', 2, FALSE);

INSERT INTO Motoboy
(id_motoboy, nome, cpf, email, senha, telefone, placa, latitude, longitude, disponibilidade, avaliacao, status_cadastro)
VALUES
(1, 'Carlos Silva', '12345678901', 'carlos@email.com', 'teste123', '13988880001', 'ABC1234', -24.32000000, -46.99000000, TRUE, 4.8, 'Aprovado'),
(2, 'João Santos', '23456789012', 'joao@email.com', 'teste123', '13988880002', 'DEF5678', -24.32500000, -46.98500000, FALSE, 4.5, 'Aprovado'),
(3, 'Pedro Oliveira', '34567890123', 'pedro@email.com', 'teste123', '13988880003', 'GHI9012', -24.33000000, -46.98000000, TRUE, 5.0, 'Pendente');

INSERT INTO Administrador
(id_admin, nome, email, senha)
VALUES
(1, 'Administrador Geral', 'admin@verdy.com', 'senha123');

INSERT INTO Endereco_Loja
(id_endereco_loja, id_loja, id_endereco, descricao, principal)
VALUES
(1, 1, 1, 'Unidade principal', TRUE),
(2, 2, 3, 'Unidade principal', TRUE),
(3, 3, 2, 'Unidade principal', TRUE);

INSERT INTO Entrega
(id_entrega, fk_loja, fk_motoboy, fk_endereco_coleta, id_endereco_destino, nome_destinatario, telefone_destinatario, tipo_produto, data_agendamento, valor, distancia, status, observacoes)
VALUES
(1, 1, 1, 1, 4, 'Mariana Costa', '13977770001', 'Bolos e doces', NULL, 18.50, 4.20, 'Concluída', 'Entrega finalizada'),
(2, 2, 2, 2, 5, 'Lucas Ferreira', '13977770002', 'Pães e salgados', NULL, 12.00, 2.50, 'Em andamento', 'Entregar na portaria'),
(3, 1, NULL, 1, 5, 'Ana Oliveira', '13977770003', 'Doces', NULL, 15.00, 3.10, 'Pendente', 'Aguardando motoboy'),
(4, 3, 1, 3, 4, 'Roberto Lima', '13977770004', 'Bolo de aniversário', '2027-01-02 15:00:00', 25.00, 6.80, 'Agendada', 'Entrega programada');

INSERT INTO Mensagem
(id_mensagem, id_entrega, remetente, conteudo, visualizada)
VALUES
(1, 1, 'Loja', 'O pedido está pronto para retirada.', TRUE),
(2, 1, 'Motoboy', 'Pedido entregue com sucesso.', TRUE),
(3, 2, 'Loja', 'O pedido já pode ser retirado.', TRUE),
(4, 2, 'Motoboy', 'Estou a caminho.', FALSE),
(5, 3, 'Loja', 'Aguardando um entregador.', FALSE);

INSERT INTO Comprovante
(id_comprovante, id_entrega, foto, latitude, longitude, codigo_verificacao, confirmacao_destinatario, data_confirmacao)
VALUES
(1, 1, 'comprovante_001.jpg', -24.33000000, -46.98000000, 'ABC123', TRUE, CURRENT_TIMESTAMP);

INSERT INTO Avaliacao
(id_avaliacao, id_entrega, nota, comentario)
VALUES
(1, 1, 5, 'Entrega rápida e atendimento excelente.');

INSERT INTO Pagamento
(id_pagamento, id_entrega, valor_total, taxa_plataforma, forma_pagamento, status_pagamento, data_pagamento)
VALUES
(1, 1, 18.50, 2.00, 'Pix', 'Pago', CURRENT_TIMESTAMP),
(2, 2, 12.00, 1.50, 'Cartão', 'Pendente', NULL),
(3, 3, 15.00, 1.80, 'Dinheiro', 'Pendente', NULL);

INSERT INTO Ocorrencia
(id_ocorrencia, id_entrega, descricao, tipo_ocorrencia, status)
VALUES
(1, 2, 'Destinatário não respondeu ao contato.', 'Destinatário ausente', 'Aberta'),
(2, 1, 'Entrega realizada normalmente.', 'Entrega concluída', 'Resolvida');

INSERT INTO Localizacao
(id_localizacao, id_motoboy, id_entrega, latitude, longitude)
VALUES
(1, 1, 1, -24.33000000, -46.98000000),
(2, 2, 2, -24.32500000, -46.98500000),
(3, 1, 4, -24.32000000, -46.99000000);
