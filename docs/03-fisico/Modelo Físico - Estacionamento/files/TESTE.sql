SELECT placa, data_hora_entrada
FROM estadia
WHERE data_hora_saida IS NULL
ORDER BY data_hora_entrada ASC;

SELECT placa, cod_modelo
FROM veiculo
WHERE cod_cliente IS NULL
ORDER BY placa;

SELECT cod_contrato,
       printf('%02d/%d', competencia_mes, competencia_ano) AS competencia,
       data_vencimento
FROM mensalidade
WHERE data_pagamento IS NULL
ORDER BY data_vencimento, cod_contrato;

SELECT valor_hora, inicio_vigencia
FROM tarifa
WHERE inicio_vigencia <= '2024-03-05'
ORDER BY inicio_vigencia DESC
LIMIT 1;

SELECT date(data_hora_entrada) AS dia, COUNT(*) AS qtd_estadias
FROM estadia
GROUP BY date(data_hora_entrada)
ORDER BY dia;

SELECT forma_pagamento, COUNT(*) AS qtd_pagamentos, SUM(valor) AS total_recebido
FROM pagamento
GROUP BY forma_pagamento
ORDER BY forma_pagamento;

SELECT tipo, COUNT(*) AS qtd_ocorrencias
FROM ocorrencia
GROUP BY tipo
ORDER BY qtd_ocorrencias DESC, tipo;

SELECT ROUND(AVG((strftime('%s', data_hora_saida) - strftime('%s', data_hora_entrada)) / 60.0), 2)
       AS permanencia_media_min
FROM estadia
WHERE data_hora_saida IS NOT NULL;

SELECT e.cod_estadia, e.placa, ma.nome AS marca, mo.nome AS modelo
FROM estadia e
JOIN veiculo v  ON v.placa = e.placa
JOIN modelo  mo ON mo.cod_modelo = v.cod_modelo
JOIN marca   ma ON ma.cod_marca = mo.cod_marca
ORDER BY e.cod_estadia;

SELECT c.cod_contrato, cl.nome AS cliente, c.placa, mo.nome AS modelo
FROM contrato c
JOIN cliente cl ON cl.cod_cliente = c.cod_cliente
JOIN veiculo v  ON v.placa = c.placa
JOIN modelo  mo ON mo.cod_modelo = v.cod_modelo
ORDER BY c.cod_contrato;

SELECT l.cod_loja, l.nome, COUNT(e.cod_estadia) AS qtd_estadias
FROM loja_conveniada l
LEFT JOIN estadia e ON e.cod_loja = l.cod_loja
GROUP BY l.cod_loja, l.nome
ORDER BY l.cod_loja;

SELECT o.data_hora, o.tipo, e.placa, f.nome AS funcionario
FROM ocorrencia o
JOIN estadia     e ON e.cod_estadia = o.cod_estadia
JOIN funcionario f ON f.cod_funcionario = o.cod_funcionario
ORDER BY o.data_hora;

SELECT est.capacidade_maxima
       - (SELECT COUNT(*) FROM estadia WHERE data_hora_saida IS NULL) AS vagas_livres
FROM estacionamento est;

SELECT e.cod_estadia,
       e.placa,
       (strftime('%s', e.data_hora_saida) - strftime('%s', e.data_hora_entrada) + 3599) / 3600
         AS horas_cobradas,
       t.valor_hora,
       ((strftime('%s', e.data_hora_saida) - strftime('%s', e.data_hora_entrada) + 3599) / 3600)
         * t.valor_hora AS valor_devido
FROM estadia e
JOIN tarifa t
  ON t.inicio_vigencia = (SELECT MAX(t2.inicio_vigencia)
                          FROM tarifa t2
                          WHERE t2.inicio_vigencia <= date(e.data_hora_entrada))
WHERE e.data_hora_saida IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM contrato c
                  WHERE c.placa = e.placa
                    AND date(e.data_hora_entrada) BETWEEN c.data_inicio AND c.data_fim)
ORDER BY e.cod_estadia;

SELECT e.cod_estadia,
       e.placa,
       date(e.data_hora_entrada) AS data_entrada,
       CASE WHEN EXISTS (SELECT 1 FROM contrato c
                         WHERE c.placa = e.placa
                           AND date(e.data_hora_entrada) BETWEEN c.data_inicio AND c.data_fim)
            THEN 'mensalista' ELSE 'rotativa' END AS tipo_estadia
FROM estadia e
ORDER BY e.cod_estadia;

SELECT placa, COUNT(*) AS qtd_abertas
FROM estadia
WHERE data_hora_saida IS NULL
GROUP BY placa
HAVING COUNT(*) > 1;

SELECT a.placa, a.cod_contrato AS contrato_a, b.cod_contrato AS contrato_b
FROM contrato a
JOIN contrato b
  ON b.placa = a.placa
 AND a.cod_contrato < b.cod_contrato
 AND a.data_inicio <= b.data_fim
 AND b.data_inicio <= a.data_fim;
