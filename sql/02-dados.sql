PRAGMA foreign_keys = ON;
BEGIN;
INSERT INTO estacionamento VALUES (1, 'Estacionamento Universo Fictício', 'Rua Inventada, 100, Cidade Exemplo', 80);
INSERT INTO funcionario VALUES
 (1, 'Funcionário Fictício 1', 'FUN-001'),
 (2, 'Funcionário Fictício 2', 'FUN-002'),
 (3, 'Funcionário Fictício 3', 'FUN-003');
INSERT INTO cliente VALUES
 (1, 'Cliente Fictício 1', 'CLI-001'),
 (2, 'Cliente Fictício 2', 'CLI-002'),
 (3, 'Cliente Fictício 3', 'CLI-003'),
 (4, 'Cliente Fictício 4', 'CLI-004'),
 (5, 'Cliente Fictício 5', 'CLI-005');
INSERT INTO veiculo VALUES
 ('FIC0001', 1, 1),
 ('FIC0002', 2, 2),
 ('FIC0003', 7, 3),
 ('FIC0004', 8, 4),
 ('FIC0005', 15, 5),
 ('FIC0006', 16, NULL),
 ('FIC0007', 22, NULL),
 ('FIC0008', 27, NULL),
 ('FIC0009', 35, NULL),
 ('FIC0010', 39, NULL),
 ('FIC0011', 44, NULL),
 ('FIC0012', 48, NULL),
 ('FIC0013', 53, NULL),
 ('FIC0014', 56, NULL),
 ('FIC0015', 59, NULL);
INSERT INTO tarifa VALUES
 (1, '2024-01-01', 500),
 (2, '2024-03-06', 700);
INSERT INTO loja VALUES
 (1, 'Loja Fictícia Aurora', 'L01'),
 (2, 'Loja Fictícia Cometa', 'L02'),
 (3, 'Loja Fictícia Órbita', 'L03');
INSERT INTO contrato VALUES
 (1, 1, 'FIC0001', '2024-03-01', '2024-03-31', 30000),
 (2, 2, 'FIC0002', '2024-03-01', '2024-04-30', 35000),
 (3, 3, 'FIC0003', '2023-12-01', '2024-02-29', 28000);
INSERT INTO mensalidade VALUES
 (1, 1, 2024, 3, '2024-03-10', '2024-03-09'),
 (2, 2, 2024, 3, '2024-03-10', '2024-03-10'),
 (3, 2, 2024, 4, '2024-04-10', NULL),
 (4, 3, 2024, 1, '2024-01-10', '2024-01-08'),
 (5, 3, 2024, 2, '2024-02-10', NULL),
 (6, 3, 2023, 12, '2023-12-10', NULL);
INSERT INTO estadia VALUES
 (1, 'FIC0001', 1, '2024-03-04 08:00:00', '2024-03-04 10:00:00', 2),
 (2, 'FIC0002', 2, '2024-03-04 09:00:00', '2024-03-04 11:00:00', 1),
 (3, 'FIC0003', 3, '2024-03-04 10:00:00', '2024-03-04 12:30:00', 2),
 (4, 'FIC0004', 1, '2024-03-04 08:00:00', '2024-03-04 10:00:00', 1),
 (5, 'FIC0005', 2, '2024-03-04 09:00:00', '2024-03-04 11:00:00', 2),
 (6, 'FIC0006', 3, '2024-03-04 10:00:00', '2024-03-04 12:30:00', 1),
 (7, 'FIC0007', 1, '2024-03-04 08:00:00', '2024-03-04 10:00:00', 2),
 (8, 'FIC0008', 2, '2024-03-04 09:00:00', '2024-03-04 11:00:00', 1),
 (9, 'FIC0009', 3, '2024-03-04 10:00:00', '2024-03-04 12:30:00', NULL),
 (10, 'FIC0010', 1, '2024-03-04 08:00:00', '2024-03-04 10:00:00', NULL),
 (11, 'FIC0001', 2, '2024-03-05 08:00:00', '2024-03-05 10:00:00', NULL),
 (12, 'FIC0002', 3, '2024-03-05 09:00:00', '2024-03-05 11:30:00', NULL),
 (13, 'FIC0003', 1, '2024-03-05 10:00:00', '2024-03-05 12:00:00', NULL),
 (14, 'FIC0004', 2, '2024-03-05 08:00:00', '2024-03-05 10:00:00', NULL),
 (15, 'FIC0005', 3, '2024-03-05 09:00:00', '2024-03-05 11:30:00', NULL),
 (16, 'FIC0006', 1, '2024-03-05 10:00:00', '2024-03-05 12:00:00', NULL),
 (17, 'FIC0007', 2, '2024-03-05 08:00:00', '2024-03-05 10:00:00', NULL),
 (18, 'FIC0008', 3, '2024-03-05 09:00:00', '2024-03-05 11:30:00', NULL),
 (19, 'FIC0009', 1, '2024-03-05 10:00:00', '2024-03-05 12:00:00', NULL),
 (20, 'FIC0010', 2, '2024-03-05 08:00:00', '2024-03-05 10:00:00', NULL),
 (21, 'FIC0001', 3, '2024-03-06 08:00:00', '2024-03-06 10:30:00', NULL),
 (22, 'FIC0002', 1, '2024-03-06 09:00:00', '2024-03-06 11:00:00', NULL),
 (23, 'FIC0003', 2, '2024-03-06 10:00:00', '2024-03-06 12:00:00', NULL),
 (24, 'FIC0004', 3, '2024-03-06 08:00:00', '2024-03-06 10:30:00', NULL),
 (25, 'FIC0005', 1, '2024-03-06 09:00:00', '2024-03-06 11:00:00', NULL),
 (26, 'FIC0006', 2, '2024-03-06 10:00:00', '2024-03-06 12:00:00', NULL),
 (27, 'FIC0007', 3, '2024-03-06 08:00:00', '2024-03-06 10:30:00', NULL),
 (28, 'FIC0008', 1, '2024-03-06 09:00:00', NULL, NULL),
 (29, 'FIC0009', 2, '2024-03-06 10:00:00', NULL, NULL),
 (30, 'FIC0010', 3, '2024-03-06 08:00:00', NULL, NULL);
INSERT INTO pagamento SELECT estadia_id, CASE estadia_id % 4 WHEN 0 THEN 'dinheiro' WHEN 1 THEN 'débito' WHEN 2 THEN 'crédito' ELSE 'PIX' END, devido_centavos, (estadia_id % 3)+1 FROM v_cobranca;
INSERT INTO ocorrencia VALUES
 (1, '2024-03-04 09:01:00', 'objeto encontrado', 'Registro inteiramente fictício 1', 1, 2),
 (2, '2024-03-04 09:02:00', 'orientação', 'Registro inteiramente fictício 2', 2, 3),
 (3, '2024-03-04 09:03:00', 'objeto encontrado', 'Registro inteiramente fictício 3', 3, 1),
 (4, '2024-03-04 09:04:00', 'orientação', 'Registro inteiramente fictício 4', 4, 2),
 (5, '2024-03-04 09:05:00', 'objeto encontrado', 'Registro inteiramente fictício 5', 5, 3);
COMMIT;
