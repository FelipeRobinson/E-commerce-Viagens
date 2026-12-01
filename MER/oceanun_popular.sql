-- =====================================================================
-- Carga de dados de exemplo - banco oceanun (MySQL 8.0.16+)
-- Executar DEPOIS do script de criacao (oceanun_seed.sql).
-- Todos os dados sao ficticios. Os CPFs sao matematicamente validos,
-- mas nao pertencem a pessoas reais. Os hashes de senha e de token sao
-- apenas ilustrativos: usuarios reais devem ter o hash gerado pela
-- aplicacao (ex.: bcrypt).
-- =====================================================================

USE oceanun;

-- ---------------------------------------------------------------------
-- USUARIO (6)
-- ---------------------------------------------------------------------
INSERT INTO usuario
    (id_usuario, nome, cpf, email, senha_hash, idade, telefone, endereco, perfil, status, tentativas_falhas)
VALUES
    (1, 'Marina Lopes Vieira',   '52998224725', 'marina.vieira@oceanun.com.br',  '$2b$12$ilustrativoMarinaHashNaoUsarEmProducaoXXXXXXXXXXXXXXXXXXXX', 41, '(19) 99812-3401', 'Rua das Acácias, 120, Cambuí, Campinas - SP',        'Gestor',    'ativa',     0),
    (2, 'Rafael Azevedo Santos', '11144477735', 'rafael.santos@oceanun.com.br',  '$2b$12$ilustrativoRafaelHashNaoUsarEmProducaoXXXXXXXXXXXXXXXXXXXX', 29, '(19) 99754-2210', 'Av. Brasil, 845, Jardim Guanabara, Campinas - SP',   'Atendente', 'ativa',     0),
    (3, 'Camila Ferreira Rocha', '12345678909', 'camila.rocha@oceanun.com.br',   '$2b$12$ilustrativoCamilaHashNaoUsarEmProducaoXXXXXXXXXXXXXXXXXXXX', 34, '(19) 99633-7788', 'Rua Barão de Jaguara, 56, Centro, Campinas - SP',   'Atendente', 'ativa',     1),
    (4, 'Bruno Tavares Almeida', '93541134780', 'bruno.almeida@oceanun.com.br',  '$2b$12$ilustrativoBrunoHashNaoUsarEmProducaoXXXXXXXXXXXXXXXXXXXXX', 27, '(19) 99521-4036', 'Rua Joaquim Vilac, 310, Vila Nova, Campinas - SP',  'Atendente', 'ativa',     0),
    (5, 'Juliana Prado Mendes',  '39053344705', 'juliana.mendes@oceanun.com.br', '$2b$12$ilustrativoJulianaHashNaoUsarEmProducaoXXXXXXXXXXXXXXXXXXX', 31, '(19) 99487-9152', 'Rua Sales de Oliveira, 77, Taquaral, Campinas - SP', 'Atendente', 'bloqueada', 5),
    (6, 'Eduardo Nunes Barbosa', '16899535009', 'eduardo.barbosa@oceanun.com.br','$2b$12$ilustrativoEduardoHashNaoUsarEmProducaoXXXXXXXXXXXXXXXXXXX', 38, '(19) 99366-1204', 'Av. Norte-Sul, 1500, Sousas, Campinas - SP',        'Atendente', 'ativa',     0);

-- ---------------------------------------------------------------------
-- TOKEN_REDEFINICAO (5)
-- ---------------------------------------------------------------------
INSERT INTO token_redefinicao (id_token, id_usuario, token_hash, expira_em, usado) VALUES
    (1, 5, '9f2c4e7a1b8d03a65c9e41f7d2b0a86e3c5f19d47a82e6b0c3d1f5a79e284b60', '2026-11-30 18:00:00', FALSE),
    (2, 2, '3b7d91e0c4a2685f1d0e9a37b5c8f246a1e03d9b7c5f2a84e6d1b0c93f7a5e12', '2026-10-12 10:30:00', TRUE),
    (3, 3, 'c81a5f3e9d207b46a0e5c2f8d1b93a7e4f60c8d2a5b1e97f3d04a6c8b2e5f109', '2026-11-03 09:00:00', TRUE),
    (4, 4, '5e0d8a2c7f13b94e6a1d5c80f3e7b2a9d46c1f08e5a3b7d92c4f6e1a0b8d3c57', '2026-11-15 20:15:00', FALSE),
    (5, 6, 'a47e1c9b3d5f08e2c6a9d1b4f7e30c58a2d6b9e1f4c7a03d85e2b6c9f1a4d7e0', '2026-09-28 08:45:00', TRUE);

-- ---------------------------------------------------------------------
-- ETAPA_FUNIL (o script de criacao ja insere 1-3; aqui entram 4 e 5)
-- ---------------------------------------------------------------------
INSERT INTO etapa_funil (id_etapa, nome, ordem) VALUES
    (4, 'Pós-venda', 4),
    (5, 'Perdido',   5);

-- ---------------------------------------------------------------------
-- CLIENTE (8)
-- ---------------------------------------------------------------------
INSERT INTO cliente
    (id_cliente, nome, cpf, email, telefone, endereco, canal_comunicacao, id_etapa, id_usuario_alteracao, data_ultima_alteracao)
VALUES
    (1, 'Ana Beatriz Souza',   '98765432100', 'ana.souza@email.com',      '(19) 98123-4567', 'Rua Dr. Quirino, 210, Centro, Campinas - SP',           'WhatsApp',  3, 3,    '2026-11-20 14:32:00'),
    (2, 'Carlos Eduardo Lima', '22233344405', 'carlos.lima@email.com',    '(19) 98234-5678', 'Av. Francisco Glicério, 980, Centro, Campinas - SP',    'Instagram', 2, 3,    '2026-11-25 16:40:00'),
    (3, 'Fernanda Oliveira',   '33344455508', 'fernanda.oliveira@email.com','(11) 97345-6789','Rua Augusta, 1500, Consolação, São Paulo - SP',         'WhatsApp',  1, NULL, NULL),
    (4, 'Rodrigo Martins',     '44455566619', 'rodrigo.martins@email.com','(19) 98456-7890', 'Rua Carlos Gomes, 45, Cambuí, Campinas - SP',            'TikTok',    4, 2,    '2026-10-05 15:00:00'),
    (5, 'Patrícia Gomes',      '55566677720', 'patricia.gomes@email.com', '(19) 98567-8901', 'Av. Orozimbo Maia, 700, Cambuí, Campinas - SP',          'WhatsApp',  2, 2,    '2026-11-23 13:10:00'),
    (6, 'Thiago Ribeiro',      '66677788830', 'thiago.ribeiro@email.com', '(19) 98678-9012', 'Rua Padre Vieira, 320, Centro, Campinas - SP',           'Instagram', 5, 4,    '2026-11-18 17:45:00'),
    (7, 'Larissa Castro',      '77788899941', 'larissa.castro@email.com', '(19) 98789-0123', 'Rua Coronel Quirino, 88, Cambuí, Campinas - SP',         'WhatsApp',  3, 2,    '2026-11-22 12:00:00'),
    (8, 'Marcelo Dias',        '11223344517', 'marcelo.dias@email.com',   '(19) 98890-1234', 'Av. Andrade Neves, 1200, Botafogo, Campinas - SP',       'TikTok',    1, NULL, NULL);

-- ---------------------------------------------------------------------
-- DESTINO (6)
-- ---------------------------------------------------------------------
INSERT INTO destino (id_destino, nome) VALUES
    (1, 'Fernando de Noronha'),
    (2, 'Gramado'),
    (3, 'Maceió'),
    (4, 'Foz do Iguaçu'),
    (5, 'Lisboa'),
    (6, 'Santiago');

-- ---------------------------------------------------------------------
-- INTERESSE_DESTINO (11)
-- ---------------------------------------------------------------------
INSERT INTO interesse_destino (id_cliente, id_destino) VALUES
    (1, 3), (1, 5),
    (2, 2), (2, 4),
    (3, 1),
    (4, 1),
    (5, 3),
    (6, 6),
    (7, 2),
    (8, 5), (8, 1);

-- ---------------------------------------------------------------------
-- PACOTE (7)
-- ---------------------------------------------------------------------
INSERT INTO pacote (id_pacote, id_destino, nome, preco) VALUES
    (1, 1, 'Noronha Essencial - 5 noites',        6890.00),
    (2, 2, 'Gramado Inverno Romântico - 4 noites', 3250.00),
    (3, 3, 'Maceió All Inclusive - 7 noites',     5480.00),
    (4, 4, 'Foz do Iguaçu e Cataratas - 3 noites', 2190.00),
    (5, 5, 'Lisboa Clássica - 8 dias',            9750.00),
    (6, 6, 'Santiago e Vale Nevado - 6 dias',     7320.00),
    (7, 2, 'Gramado Família - 5 noites',          4180.00);

-- ---------------------------------------------------------------------
-- TAREFA (8)
-- ---------------------------------------------------------------------
INSERT INTO tarefa (id_tarefa, descricao, prazo_limite, concluida, id_cliente, id_usuario) VALUES
    (1, 'Enviar orçamento de Gramado para o cliente',           '2026-12-02', FALSE, 2, 3),
    (2, 'Retornar contato sobre o pacote de Fernando de Noronha','2026-11-29', FALSE, 3, 2),
    (3, 'Confirmar dados de embarque para Lisboa',              '2026-12-10', FALSE, 1, 3),
    (4, 'Solicitar avaliação pós-viagem',                       '2026-11-25', TRUE,  4, 4),
    (5, 'Reenviar proposta de Maceió com desconto',             '2026-11-27', FALSE, 5, 2),
    (6, 'Registrar motivo da perda do cliente',                 '2026-11-20', TRUE,  6, 4),
    (7, 'Enviar voucher e roteiro de Gramado Família',          '2026-11-24', TRUE,  7, 2),
    (8, 'Ligar para apresentar pacotes de Lisboa e Noronha',    '2026-12-05', FALSE, 8, 3);

-- ---------------------------------------------------------------------
-- HISTORICO (12)
-- ---------------------------------------------------------------------
INSERT INTO historico (id_historico, id_cliente, id_usuario, id_tarefa, tipo_evento, descricao, data_hora) VALUES
    (1,  1, 3, NULL, 'Cadastro',         'Cliente cadastrado após contato pelo WhatsApp',               '2026-10-10 09:15:00'),
    (2,  1, 3, NULL, 'Mudança de etapa', 'Prospecção → Fechamento',                                     '2026-11-20 14:32:00'),
    (3,  2, 3, NULL, 'Mudança de etapa', 'Prospecção → Orçamento',                                      '2026-11-25 16:40:00'),
    (4,  2, 3, 1,    'Tarefa criada',    'Enviar orçamento de Gramado para o cliente',                  '2026-11-26 10:05:00'),
    (5,  3, 2, NULL, 'Contato',          NULL,                                                          '2026-11-15 08:50:00'),
    (6,  3, 2, 2,    'Tarefa criada',    'Retornar contato sobre o pacote de Fernando de Noronha',      '2026-11-27 11:20:00'),
    (7,  4, 2, NULL, 'Venda',            'Venda do pacote Noronha Essencial concluída',                 '2026-10-05 15:00:00'),
    (8,  4, 4, 4,    'Tarefa criada',    'Solicitar avaliação pós-viagem',                              '2026-11-20 09:30:00'),
    (9,  5, 2, 5,    'Tarefa criada',    'Reenviar proposta de Maceió com desconto',                    '2026-11-23 13:10:00'),
    (10, 6, 4, NULL, 'Mudança de etapa', 'Orçamento → Perdido (optou por outra agência)',               '2026-11-18 17:45:00'),
    (11, 7, 2, NULL, 'Venda',            'Venda do pacote Gramado Família concluída',                   '2026-11-22 12:00:00'),
    (12, 8, 3, 8,    'Tarefa criada',    'Ligar para apresentar pacotes de Lisboa e Noronha',           '2026-11-26 15:25:00');

-- ---------------------------------------------------------------------
-- VENDA (6)
-- ---------------------------------------------------------------------
INSERT INTO venda (id_venda, id_cliente, id_usuario, id_pacote, data_venda, valor_total) VALUES
    (1, 4, 2, 1, '2026-10-05', 6890.00),
    (2, 1, 3, 3, '2026-10-18', 5480.00),
    (3, 7, 2, 2, '2026-11-02', 3250.00),
    (4, 4, 4, 4, '2026-11-09', 2190.00),
    (5, 1, 3, 5, '2026-11-15', 9750.00),
    (6, 7, 4, 7, '2026-11-22', 4180.00);

-- ---------------------------------------------------------------------
-- COMISSAO (6) - 1:1 com venda; usuario = atendente da venda
-- ---------------------------------------------------------------------
INSERT INTO comissao (id_comissao, id_venda, id_usuario, percentual, valor) VALUES
    (1, 1, 2, 5.00, 344.50),
    (2, 2, 3, 5.00, 274.00),
    (3, 3, 2, 5.00, 162.50),
    (4, 4, 4, 6.00, 131.40),
    (5, 5, 3, 4.00, 390.00),
    (6, 6, 4, 5.00, 209.00);

-- ---------------------------------------------------------------------
-- Conferencia: quantidade de registros por tabela
-- ---------------------------------------------------------------------
SELECT 'usuario' AS tabela, COUNT(*) AS registros FROM usuario
UNION ALL SELECT 'token_redefinicao', COUNT(*) FROM token_redefinicao
UNION ALL SELECT 'etapa_funil',       COUNT(*) FROM etapa_funil
UNION ALL SELECT 'cliente',           COUNT(*) FROM cliente
UNION ALL SELECT 'destino',           COUNT(*) FROM destino
UNION ALL SELECT 'interesse_destino', COUNT(*) FROM interesse_destino
UNION ALL SELECT 'pacote',            COUNT(*) FROM pacote
UNION ALL SELECT 'tarefa',            COUNT(*) FROM tarefa
UNION ALL SELECT 'historico',         COUNT(*) FROM historico
UNION ALL SELECT 'venda',             COUNT(*) FROM venda
UNION ALL SELECT 'comissao',          COUNT(*) FROM comissao;
