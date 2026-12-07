PRAGMA foreign_keys = ON;

INSERT INTO estacionamento
  (cod_estacionamento, nome, logradouro, numero, bairro, cidade, uf, capacidade_maxima)
VALUES
  (1, 'Estacionamento Central Butantã', 'Rua Exemplo', '100', 'Butantã', 'São Paulo', 'SP', 80);

INSERT INTO funcionario (cod_funcionario, nome, matricula, cargo) VALUES
  (1, 'Ana Souza',      'F001', 'Atendente'),
  (2, 'Bruno Lima',     'F002', 'Atendente'),
  (3, 'Carla Mendes',   'F003', 'Supervisora');

INSERT INTO cliente (cod_cliente, nome, cpf, telefone, email) VALUES
  (1, 'Marcos Almeida',    '000.000.001-00', '(11) 90000-0001', 'marcos@exemplo.com'),
  (2, 'Patrícia Gomes',    '000.000.002-00', '(11) 90000-0002', 'patricia@exemplo.com'),
  (3, 'Roberto Nunes',     '000.000.003-00', '(11) 90000-0003', 'roberto@exemplo.com'),
  (4, 'Sandra Oliveira',   '000.000.004-00', '(11) 90000-0004', NULL),
  (5, 'Tiago Ferreira',    '000.000.005-00', NULL,              'tiago@exemplo.com');

INSERT INTO loja_conveniada (cod_loja, nome, cnpj) VALUES
  (1, 'Padaria Pão Quente',   '00.000.000/0001-01'),
  (2, 'Farmácia Saúde Já',    '00.000.000/0001-02'),
  (3, 'Livraria Boa Leitura', '00.000.000/0001-03');

INSERT INTO tarifa (cod_tarifa, valor_hora, inicio_vigencia) VALUES
  (1,  8.00, '2023-01-01'),
  (2, 10.00, '2024-03-01'),
  (3, 12.00, '2024-09-01');

INSERT INTO veiculo (placa, cod_modelo, cod_cliente) VALUES
  ('TST1A01', 15, 1),
  ('TST2B02',  9, 2),
  ('TST3C03',  1, 3),
  ('TST4D04', 35, 4),
  ('TST5E05', 18, 5),
  ('TST6F06',  2, 1),
  ('TST7G07', 10, NULL),
  ('TST8H08', 38, NULL),
  ('TST9I09', 28, NULL),
  ('TST0J10', 39, NULL),
  ('TST1K11',  4, NULL),
  ('TST2L12', 17, NULL),
  ('TST3M13', 24, NULL),
  ('TST4N14',  7, NULL),
  ('TST5O15', 13, NULL);

INSERT INTO contrato (cod_contrato, cod_cliente, placa, data_inicio, data_fim, valor_mensal) VALUES
  (1, 1, 'TST1A01', '2024-01-01', '2026-12-31', 450.00),
  (2, 2, 'TST2B02', '2024-03-01', '2025-02-28', 420.00),
  (3, 3, 'TST3C03', '2023-06-01', '2024-02-29', 400.00);

INSERT INTO mensalidade
  (cod_mensalidade, cod_contrato, competencia_mes, competencia_ano, data_vencimento, data_pagamento)
VALUES
  (1, 1, 1, 2024, '2024-01-10', '2024-01-08'),
  (2, 1, 2, 2024, '2024-02-10', '2024-02-09'),
  (3, 1, 3, 2024, '2024-03-10', NULL),
  (4, 2, 3, 2024, '2024-03-10', '2024-03-10'),
  (5, 2, 4, 2024, '2024-04-10', NULL),
  (6, 3, 2, 2024, '2024-02-10', '2024-02-12');

INSERT INTO estadia
  (cod_estadia, placa, cod_funcionario, data_hora_entrada, data_hora_saida, cod_loja)
VALUES

  ( 1, 'TST3C03', 1, '2024-02-28 08:00:00', '2024-02-28 12:00:00', NULL),
  ( 2, 'TST6F06', 1, '2024-02-28 09:10:00', '2024-02-28 11:40:00', 1),
  ( 3, 'TST7G07', 2, '2024-02-28 10:00:00', '2024-02-28 10:45:00', NULL),

  ( 4, 'TST1A01', 1, '2024-03-04 07:55:00', '2024-03-04 17:30:00', NULL),
  ( 5, 'TST8H08', 1, '2024-03-04 08:30:00', '2024-03-04 10:30:00', 1),
  ( 6, 'TST9I09', 2, '2024-03-04 09:00:00', '2024-03-04 09:50:00', NULL),
  ( 7, 'TST0J10', 2, '2024-03-04 10:15:00', '2024-03-04 14:45:00', 2),
  ( 8, 'TST6F06', 3, '2024-03-04 11:00:00', '2024-03-04 13:05:00', NULL),
  ( 9, 'TST2B02', 3, '2024-03-04 12:00:00', '2024-03-04 18:00:00', NULL),
  (10, 'TST4N14', 1, '2024-03-04 13:30:00', '2024-03-04 14:30:00', 2),

  (11, 'TST7G07', 2, '2024-03-05 08:00:00', '2024-03-05 09:30:00', NULL),
  (12, 'TST3C03', 1, '2024-03-05 08:20:00', '2024-03-05 12:20:00', 1),
  (13, 'TST1A01', 1, '2024-03-05 07:50:00', '2024-03-05 18:00:00', NULL),
  (14, 'TST8H08', 3, '2024-03-05 09:15:00', '2024-03-05 11:15:00', NULL),
  (15, 'TST5O15', 2, '2024-03-05 10:00:00', '2024-03-05 15:10:00', 2),
  (16, 'TST2B02', 3, '2024-03-05 11:30:00', '2024-03-05 17:45:00', NULL),
  (17, 'TST2L12', 1, '2024-03-05 12:00:00', '2024-03-05 12:30:00', NULL),
  (18, 'TST4D04', 2, '2024-03-05 13:00:00', '2024-03-05 16:00:00', NULL),
  (19, 'TST5E05', 3, '2024-03-05 14:20:00', '2024-03-05 15:20:00', 1),

  (20, 'TST9I09', 1, '2024-03-06 08:00:00', '2024-03-06 10:30:00', NULL),
  (21, 'TST0J10', 2, '2024-03-06 09:00:00', '2024-03-06 11:00:00', NULL),
  (22, 'TST1K11', 3, '2024-03-06 10:30:00', '2024-03-06 12:10:00', 2),
  (23, 'TST3M13', 1, '2024-03-06 11:00:00', '2024-03-06 16:00:00', NULL),
  (24, 'TST4N14', 2, '2024-03-06 12:00:00', '2024-03-06 12:20:00', NULL),
  (25, 'TST1A01', 3, '2024-03-06 08:05:00', NULL,                  NULL),

  (26, 'TST6F06', 1, '2024-09-02 09:00:00', '2024-09-02 12:30:00', 1),
  (27, 'TST1K11', 2, '2024-09-02 10:00:00', NULL,                  NULL),
  (28, 'TST2L12', 3, '2024-09-02 10:30:00', NULL,                  NULL),
  (29, 'TST3M13', 1, '2024-09-02 11:00:00', NULL,                  NULL),
  (30, 'TST2B02', 2, '2024-09-02 08:00:00', '2024-09-02 17:00:00', NULL);

INSERT INTO pagamento
  (cod_pagamento, cod_estadia, cod_funcionario, forma_pagamento, valor, data_hora)
VALUES
  ( 1,  2, 1, 'dinheiro', 24.00, '2024-02-28 11:40:00'),
  ( 2,  3, 2, 'pix',       8.00, '2024-02-28 10:45:00'),
  ( 3,  5, 1, 'debito',   20.00, '2024-03-04 10:30:00'),
  ( 4,  6, 2, 'credito',  10.00, '2024-03-04 09:50:00'),
  ( 5,  7, 2, 'dinheiro', 50.00, '2024-03-04 14:45:00'),
  ( 6,  8, 3, 'pix',      30.00, '2024-03-04 13:05:00'),
  ( 7, 10, 1, 'debito',   10.00, '2024-03-04 14:30:00'),
  ( 8, 11, 2, 'credito',  20.00, '2024-03-05 09:30:00'),
  ( 9, 12, 1, 'dinheiro', 40.00, '2024-03-05 12:20:00'),
  (10, 14, 3, 'pix',      20.00, '2024-03-05 11:15:00'),
  (11, 15, 2, 'debito',   60.00, '2024-03-05 15:10:00'),
  (12, 17, 1, 'credito',  10.00, '2024-03-05 12:30:00'),
  (13, 18, 2, 'dinheiro', 30.00, '2024-03-05 16:00:00'),
  (14, 19, 3, 'pix',      10.00, '2024-03-05 15:20:00'),
  (15, 20, 1, 'debito',   30.00, '2024-03-06 10:30:00'),
  (16, 21, 2, 'credito',  20.00, '2024-03-06 11:00:00'),
  (17, 22, 3, 'dinheiro', 20.00, '2024-03-06 12:10:00'),
  (18, 23, 1, 'pix',      50.00, '2024-03-06 16:00:00'),
  (19, 24, 2, 'debito',   10.00, '2024-03-06 12:20:00'),
  (20, 26, 1, 'credito',  48.00, '2024-09-02 12:30:00');

INSERT INTO ocorrencia
  (cod_ocorrencia, data_hora, tipo, descricao, cod_estadia, cod_funcionario)
VALUES
  (1, '2024-02-28 09:40:00', 'Ticket extraviado',        'Motorista perdeu o ticket de entrada.',          2, 1),
  (2, '2024-03-04 10:20:00', 'Colisão leve',             'Toque no para-choque ao manobrar na vaga.',      7, 2),
  (3, '2024-03-05 13:10:00', 'Veículo mal estacionado',  'Veículo ocupando duas vagas.',                  18, 2),
  (4, '2024-03-05 15:00:00', 'Ticket extraviado',        'Ticket danificado, saída conferida pela placa.', 15, 2),
  (5, '2024-03-06 09:30:00', 'Veículo mal estacionado',  'Veículo parado na faixa de circulação.',        21, 2);
