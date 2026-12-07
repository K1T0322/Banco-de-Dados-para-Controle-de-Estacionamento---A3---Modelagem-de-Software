PRAGMA foreign_keys = ON;
-- 01. Quais veículos estão no estacionamento agora? Placa e entrada, da mais antiga à mais recente.
SELECT placa, entrada FROM estadia WHERE saida IS NULL ORDER BY entrada, placa;
-- Resultado esperado:
-- placa | entrada
-- FIC0010 | 2024-03-06 08:00:00
-- FIC0008 | 2024-03-06 09:00:00
-- FIC0009 | 2024-03-06 10:00:00

-- 02. Quais veículos cadastrados não têm cliente associado?
SELECT placa, cod_modelo FROM veiculo WHERE cliente_id IS NULL ORDER BY placa;
-- Resultado esperado:
-- placa | cod_modelo
-- FIC0006 | 16
-- FIC0007 | 22
-- FIC0008 | 27
-- FIC0009 | 35
-- FIC0010 | 39
-- FIC0011 | 44
-- FIC0012 | 48
-- FIC0013 | 53
-- FIC0014 | 56
-- FIC0015 | 59

-- 03. Quais mensalidades ainda não foram pagas? Contrato, competência e vencimento.
SELECT contrato_id, printf('%02d/%04d',mes,ano) AS competencia, vencimento FROM mensalidade WHERE data_pagamento IS NULL ORDER BY vencimento, contrato_id;
-- Resultado esperado:
-- contrato_id | competencia | vencimento
-- 3 | 12/2023 | 2023-12-10
-- 3 | 02/2024 | 2024-02-10
-- 2 | 04/2024 | 2024-04-10

-- 04. Qual era a tarifa por hora vigente em 05/03/2024?
SELECT valor_hora_centavos / 100.0 AS tarifa_reais FROM tarifa WHERE inicio <= '2024-03-05' ORDER BY inicio DESC LIMIT 1;
-- Resultado esperado:
-- tarifa_reais
-- 5.0

-- 05. Quantas estadias começaram em cada dia?
SELECT date(entrada) AS dia, count(*) AS estadias FROM estadia GROUP BY date(entrada) ORDER BY dia;
-- Resultado esperado:
-- dia | estadias
-- 2024-03-04 | 10
-- 2024-03-05 | 10
-- 2024-03-06 | 10

-- 06. Quanto foi recebido em cada forma de pagamento?
SELECT forma, sum(valor_centavos)/100.0 AS recebido_reais FROM pagamento GROUP BY forma ORDER BY forma;
-- Resultado esperado:
-- forma | recebido_reais
-- PIX | 85.0
-- crédito | 64.0
-- dinheiro | 61.0
-- débito | 59.0

-- 07. Quantas ocorrências houve de cada tipo?
SELECT tipo, count(*) AS quantidade FROM ocorrencia GROUP BY tipo ORDER BY tipo;
-- Resultado esperado:
-- tipo | quantidade
-- objeto encontrado | 3
-- orientação | 2

-- 08. Qual a permanência média, em minutos, das estadias encerradas?
SELECT round(avg((CAST(strftime('%s',saida) AS INTEGER)-CAST(strftime('%s',entrada) AS INTEGER))/60.0),2) AS media_minutos FROM estadia WHERE saida IS NOT NULL;
-- Resultado esperado:
-- media_minutos
-- 130.0

-- 09. Para cada estadia, mostrar placa, marca e modelo do veículo.
SELECT e.id AS estadia_id, e.placa, ma.nome AS marca, mo.nome AS modelo FROM estadia e JOIN veiculo v ON v.placa=e.placa JOIN modelo mo ON mo.cod_modelo=v.cod_modelo JOIN marca ma ON ma.cod_marca=mo.cod_marca ORDER BY e.id;
-- Resultado esperado:
-- estadia_id | placa | marca | modelo
-- 1 | FIC0001 | Volkswagen | Gol
-- 2 | FIC0002 | Volkswagen | Polo
-- 3 | FIC0003 | Fiat | Uno
-- 4 | FIC0004 | Fiat | Mobi
-- 5 | FIC0005 | Chevrolet | Onix
-- 6 | FIC0006 | Chevrolet | Onix Plus
-- 7 | FIC0007 | Ford | Ka
-- 8 | FIC0008 | Renault | Kwid
-- 9 | FIC0009 | Toyota | Corolla
-- 10 | FIC0010 | Honda | Fit
-- 11 | FIC0001 | Volkswagen | Gol
-- 12 | FIC0002 | Volkswagen | Polo
-- 13 | FIC0003 | Fiat | Uno
-- 14 | FIC0004 | Fiat | Mobi
-- 15 | FIC0005 | Chevrolet | Onix
-- 16 | FIC0006 | Chevrolet | Onix Plus
-- 17 | FIC0007 | Ford | Ka
-- 18 | FIC0008 | Renault | Kwid
-- 19 | FIC0009 | Toyota | Corolla
-- 20 | FIC0010 | Honda | Fit
-- 21 | FIC0001 | Volkswagen | Gol
-- 22 | FIC0002 | Volkswagen | Polo
-- 23 | FIC0003 | Fiat | Uno
-- 24 | FIC0004 | Fiat | Mobi
-- 25 | FIC0005 | Chevrolet | Onix
-- 26 | FIC0006 | Chevrolet | Onix Plus
-- 27 | FIC0007 | Ford | Ka
-- 28 | FIC0008 | Renault | Kwid
-- 29 | FIC0009 | Toyota | Corolla
-- 30 | FIC0010 | Honda | Fit

-- 10. Listar contratos com nome do cliente, placa e modelo do veículo.
SELECT c.id AS contrato_id, cl.nome AS cliente, c.placa, m.nome AS modelo FROM contrato c JOIN cliente cl ON cl.id=c.cliente_id JOIN veiculo v ON v.placa=c.placa JOIN modelo m ON m.cod_modelo=v.cod_modelo ORDER BY c.id;
-- Resultado esperado:
-- contrato_id | cliente | placa | modelo
-- 1 | Cliente Fictício 1 | FIC0001 | Gol
-- 2 | Cliente Fictício 2 | FIC0002 | Polo
-- 3 | Cliente Fictício 3 | FIC0003 | Uno

-- 11. Quantas estadias cada loja conveniada vinculou, incluindo lojas sem nenhuma?
SELECT l.id, l.nome, count(e.id) AS estadias FROM loja l LEFT JOIN estadia e ON e.loja_id=l.id GROUP BY l.id,l.nome ORDER BY l.id;
-- Resultado esperado:
-- id | nome | estadias
-- 1 | Loja Fictícia Aurora | 4
-- 2 | Loja Fictícia Cometa | 4
-- 3 | Loja Fictícia Órbita | 0

-- 12. Listar ocorrências com data e hora, tipo, placa e funcionário que registrou.
SELECT o.data_hora, o.tipo, e.placa, f.nome AS funcionario FROM ocorrencia o JOIN estadia e ON e.id=o.estadia_id JOIN funcionario f ON f.id=o.funcionario_id ORDER BY o.data_hora,o.id;
-- Resultado esperado:
-- data_hora | tipo | placa | funcionario
-- 2024-03-04 09:01:00 | objeto encontrado | FIC0001 | Funcionário Fictício 2
-- 2024-03-04 09:02:00 | orientação | FIC0002 | Funcionário Fictício 3
-- 2024-03-04 09:03:00 | objeto encontrado | FIC0003 | Funcionário Fictício 1
-- 2024-03-04 09:04:00 | orientação | FIC0004 | Funcionário Fictício 2
-- 2024-03-04 09:05:00 | objeto encontrado | FIC0005 | Funcionário Fictício 3

-- 13. Quantas vagas estão livres agora?
SELECT capacidade-(SELECT count(*) FROM estadia WHERE saida IS NULL) AS vagas_livres FROM estacionamento WHERE id=1;
-- Resultado esperado:
-- vagas_livres
-- 77

-- 14. Qual o valor devido por rotativa encerrada, tarifa da entrada e fração como hora cheia?
SELECT estadia_id, horas_cobradas, valor_hora_centavos/100.0 AS tarifa_reais, devido_centavos/100.0 AS devido_reais FROM v_cobranca ORDER BY estadia_id;
-- Resultado esperado:
-- estadia_id | horas_cobradas | tarifa_reais | devido_reais
-- 3 | 3 | 5.0 | 15.0
-- 4 | 2 | 5.0 | 10.0
-- 5 | 2 | 5.0 | 10.0
-- 6 | 3 | 5.0 | 15.0
-- 7 | 2 | 5.0 | 10.0
-- 8 | 2 | 5.0 | 10.0
-- 9 | 3 | 5.0 | 15.0
-- 10 | 2 | 5.0 | 10.0
-- 13 | 2 | 5.0 | 10.0
-- 14 | 2 | 5.0 | 10.0
-- 15 | 3 | 5.0 | 15.0
-- 16 | 2 | 5.0 | 10.0
-- 17 | 2 | 5.0 | 10.0
-- 18 | 3 | 5.0 | 15.0
-- 19 | 2 | 5.0 | 10.0
-- 20 | 2 | 5.0 | 10.0
-- 23 | 2 | 7.0 | 14.0
-- 24 | 3 | 7.0 | 21.0
-- 25 | 2 | 7.0 | 14.0
-- 26 | 2 | 7.0 | 14.0
-- 27 | 3 | 7.0 | 21.0

-- 15. Classificar cada estadia como rotativa ou de mensalista pelo contrato vigente na entrada.
SELECT id AS estadia_id, placa, tipo FROM v_estadia ORDER BY id;
-- Resultado esperado:
-- estadia_id | placa | tipo
-- 1 | FIC0001 | mensalista
-- 2 | FIC0002 | mensalista
-- 3 | FIC0003 | rotativa
-- 4 | FIC0004 | rotativa
-- 5 | FIC0005 | rotativa
-- 6 | FIC0006 | rotativa
-- 7 | FIC0007 | rotativa
-- 8 | FIC0008 | rotativa
-- 9 | FIC0009 | rotativa
-- 10 | FIC0010 | rotativa
-- 11 | FIC0001 | mensalista
-- 12 | FIC0002 | mensalista
-- 13 | FIC0003 | rotativa
-- 14 | FIC0004 | rotativa
-- 15 | FIC0005 | rotativa
-- 16 | FIC0006 | rotativa
-- 17 | FIC0007 | rotativa
-- 18 | FIC0008 | rotativa
-- 19 | FIC0009 | rotativa
-- 20 | FIC0010 | rotativa
-- 21 | FIC0001 | mensalista
-- 22 | FIC0002 | mensalista
-- 23 | FIC0003 | rotativa
-- 24 | FIC0004 | rotativa
-- 25 | FIC0005 | rotativa
-- 26 | FIC0006 | rotativa
-- 27 | FIC0007 | rotativa
-- 28 | FIC0008 | rotativa
-- 29 | FIC0009 | rotativa
-- 30 | FIC0010 | rotativa

-- 16. Auditoria: quais placas têm mais de uma estadia em aberto?
SELECT placa, count(*) AS estadias_abertas FROM estadia WHERE saida IS NULL GROUP BY placa HAVING count(*)>1 ORDER BY placa;
-- Resultado esperado:
-- placa | estadias_abertas
-- (vazio: 0 linhas)

-- 17. Auditoria: quais contratos do mesmo veículo têm períodos sobrepostos?
SELECT a.placa, a.id AS contrato_1, b.id AS contrato_2 FROM contrato a JOIN contrato b ON a.placa=b.placa AND a.id<b.id AND a.inicio<=b.fim AND b.inicio<=a.fim ORDER BY a.placa,a.id,b.id;
-- Resultado esperado:
-- placa | contrato_1 | contrato_2
-- (vazio: 0 linhas)
