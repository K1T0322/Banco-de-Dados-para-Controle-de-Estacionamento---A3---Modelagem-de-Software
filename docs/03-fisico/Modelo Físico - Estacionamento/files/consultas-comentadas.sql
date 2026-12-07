-- 1) Veículos dentro agora (sem saída), do mais antigo ao mais recente
SELECT placa, data_hora_entrada
FROM estadia
WHERE data_hora_saida IS NULL
ORDER BY data_hora_entrada ASC;

-- 2) Veículos sem cliente: o filtro é IS NULL (não use = "1" nem = NULL)
SELECT placa, cod_modelo
FROM veiculo
WHERE cod_cliente IS NULL
ORDER BY placa;

-- 3) Mensalidades pendentes: sem data de pagamento
SELECT cod_contrato,
       printf('%02d/%d', competencia_mes, competencia_ano) AS competencia,
       data_vencimento
FROM mensalidade
WHERE data_pagamento IS NULL
ORDER BY data_vencimento, cod_contrato;

-- 4) Tarifa vigente em 05/03/2024: a de início mais recente que não passe dessa data
SELECT valor_hora, inicio_vigencia
FROM tarifa
WHERE inicio_vigencia <= '2024-03-05'
ORDER BY inicio_vigencia DESC
LIMIT 1;

-- 11) Estadias por loja: LEFT JOIN mantém a loja que tem zero
SELECT l.cod_loja, l.nome, COUNT(e.cod_estadia) AS qtd_estadias
FROM loja_conveniada l
LEFT JOIN estadia e ON e.cod_loja = l.cod_loja
GROUP BY l.cod_loja, l.nome
ORDER BY l.cod_loja;

-- 13) Vagas livres: capacidade menos quem está dentro (esperado: 76)
SELECT est.capacidade_maxima
       - (SELECT COUNT(*) FROM estadia WHERE data_hora_saida IS NULL) AS vagas_livres
FROM estacionamento est;

-- 14) Valor devido nas estadias rotativas encerradas
-- horas = (segundos + 3599) / 3600 -> divisão inteira que arredonda para cima
-- NOT EXISTS de contrato vigente -> é rotativa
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

-- 15) Tipo da estadia: mensalista se havia contrato vigente na data da entrada
SELECT e.cod_estadia,
       e.placa,
       date(e.data_hora_entrada) AS data_entrada,
       CASE WHEN EXISTS (SELECT 1 FROM contrato c
                         WHERE c.placa = e.placa
                           AND date(e.data_hora_entrada) BETWEEN c.data_inicio AND c.data_fim)
            THEN 'mensalista' ELSE 'rotativa' END AS tipo_estadia
FROM estadia e
ORDER BY e.cod_estadia;
