PRAGMA foreign_keys = ON;
BEGIN;
CREATE TABLE estacionamento (
 id INTEGER PRIMARY KEY CHECK (id = 1),
 nome TEXT NOT NULL CHECK (length(trim(nome)) > 0),
 endereco TEXT NOT NULL,
 capacidade INTEGER NOT NULL CHECK (capacidade > 0)
);
CREATE TABLE funcionario (
 id INTEGER PRIMARY KEY,
 nome TEXT NOT NULL,
 matricula TEXT NOT NULL UNIQUE
);
CREATE TABLE cliente (
 id INTEGER PRIMARY KEY,
 nome TEXT NOT NULL,
 codigo TEXT NOT NULL UNIQUE
);
CREATE TABLE veiculo (
 placa TEXT PRIMARY KEY NOT NULL CHECK (length(placa) = 7 AND placa = upper(placa)),
 cod_modelo INTEGER NOT NULL REFERENCES modelo(cod_modelo),
 cliente_id INTEGER REFERENCES cliente(id)
);
CREATE TABLE tarifa (
 id INTEGER PRIMARY KEY,
 inicio TEXT NOT NULL UNIQUE CHECK (date(inicio) IS NOT NULL AND date(inicio) = inicio),
 valor_hora_centavos INTEGER NOT NULL CHECK (typeof(valor_hora_centavos) = 'integer' AND valor_hora_centavos > 0)
);
CREATE TABLE loja (
 id INTEGER PRIMARY KEY,
 nome TEXT NOT NULL,
 codigo TEXT NOT NULL UNIQUE
);
CREATE TABLE contrato (
 id INTEGER PRIMARY KEY,
 cliente_id INTEGER NOT NULL REFERENCES cliente(id),
 placa TEXT NOT NULL REFERENCES veiculo(placa),
 inicio TEXT NOT NULL CHECK (date(inicio) IS NOT NULL AND date(inicio) = inicio),
 fim TEXT NOT NULL CHECK (date(fim) IS NOT NULL AND date(fim) = fim AND fim >= inicio),
 valor_mensal_centavos INTEGER NOT NULL CHECK (typeof(valor_mensal_centavos) = 'integer' AND valor_mensal_centavos > 0)
);
CREATE TABLE mensalidade (
 id INTEGER PRIMARY KEY,
 contrato_id INTEGER NOT NULL REFERENCES contrato(id),
 ano INTEGER NOT NULL CHECK (ano BETWEEN 1 AND 9999),
 mes INTEGER NOT NULL CHECK (mes BETWEEN 1 AND 12),
 vencimento TEXT NOT NULL CHECK (date(vencimento) IS NOT NULL AND date(vencimento) = vencimento),
 data_pagamento TEXT CHECK (data_pagamento IS NULL OR (date(data_pagamento) IS NOT NULL AND date(data_pagamento) = data_pagamento)),
 UNIQUE (contrato_id, ano, mes)
);
CREATE TABLE estadia (
 id INTEGER PRIMARY KEY,
 placa TEXT NOT NULL REFERENCES veiculo(placa),
 funcionario_id INTEGER NOT NULL REFERENCES funcionario(id),
 entrada TEXT NOT NULL DEFAULT (datetime('now'))
  CHECK (datetime(entrada) IS NOT NULL AND datetime(entrada) = entrada),
 saida TEXT CHECK (saida IS NULL OR (datetime(saida) IS NOT NULL AND datetime(saida) = saida AND saida > entrada)),
 loja_id INTEGER REFERENCES loja(id)
);
CREATE TABLE pagamento (
 estadia_id INTEGER PRIMARY KEY REFERENCES estadia(id),
 forma TEXT NOT NULL CHECK (forma IN ('dinheiro', 'débito', 'crédito', 'PIX')),
 valor_centavos INTEGER NOT NULL CHECK (typeof(valor_centavos) = 'integer' AND valor_centavos > 0),
 funcionario_id INTEGER NOT NULL REFERENCES funcionario(id)
);
CREATE TABLE ocorrencia (
 id INTEGER PRIMARY KEY,
 data_hora TEXT NOT NULL CHECK (datetime(data_hora) IS NOT NULL AND datetime(data_hora) = data_hora),
 tipo TEXT NOT NULL CHECK (length(trim(tipo)) > 0),
 descricao TEXT NOT NULL CHECK (length(trim(descricao)) > 0),
 estadia_id INTEGER NOT NULL REFERENCES estadia(id),
 funcionario_id INTEGER NOT NULL REFERENCES funcionario(id)
);
CREATE INDEX idx_estadia_placa ON estadia(placa);
CREATE INDEX idx_estadia_aberta ON estadia(entrada) WHERE saida IS NULL;
CREATE INDEX idx_contrato_placa_vigencia ON contrato(placa, inicio, fim);
CREATE INDEX idx_veiculo_modelo ON veiculo(cod_modelo);
CREATE INDEX idx_ocorrencia_estadia ON ocorrencia(estadia_id);
-- O término de cada tarifa é a véspera do próximo início: não há sobreposição.
CREATE VIEW v_estadia AS
SELECT e.*, CASE WHEN EXISTS (
 SELECT 1 FROM contrato c WHERE c.placa=e.placa
 AND date(e.entrada) BETWEEN c.inicio AND c.fim
) THEN 'mensalista' ELSE 'rotativa' END AS tipo
FROM estadia e;
CREATE VIEW v_cobranca AS
SELECT e.id AS estadia_id,
 t.id AS tarifa_id,
 (CAST(strftime('%s',e.saida) AS INTEGER)-CAST(strftime('%s',e.entrada) AS INTEGER)+3599)/3600 AS horas_cobradas,
 t.valor_hora_centavos,
 ((CAST(strftime('%s',e.saida) AS INTEGER)-CAST(strftime('%s',e.entrada) AS INTEGER)+3599)/3600)*t.valor_hora_centavos AS devido_centavos
FROM v_estadia e JOIN tarifa t ON t.inicio=(
 SELECT max(t2.inicio) FROM tarifa t2 WHERE t2.inicio <= date(e.entrada)
)
WHERE e.tipo='rotativa' AND e.saida IS NOT NULL;
-- Validação do pagamento nas duas operações possíveis.
CREATE TRIGGER pagamento_insert BEFORE INSERT ON pagamento BEGIN
 SELECT CASE WHEN NOT EXISTS (
 SELECT 1 FROM v_cobranca WHERE estadia_id=NEW.estadia_id AND devido_centavos=NEW.valor_centavos
 ) THEN RAISE(ABORT, 'Pagamento exige rotativa encerrada e valor correto') END;
END;
CREATE TRIGGER pagamento_update BEFORE UPDATE ON pagamento BEGIN
 SELECT CASE WHEN NOT EXISTS (
 SELECT 1 FROM v_cobranca WHERE estadia_id=NEW.estadia_id AND devido_centavos=NEW.valor_centavos
 ) THEN RAISE(ABORT, 'Pagamento exige rotativa encerrada e valor correto') END;
END;
-- Históricos usados no cálculo são imutáveis; correções exigem reconstrução revisada.
CREATE TRIGGER tarifa_update BEFORE UPDATE ON tarifa BEGIN
 SELECT RAISE(ABORT, 'Tarifa histórica imutável');
END;
CREATE TRIGGER tarifa_delete BEFORE DELETE ON tarifa BEGIN
 SELECT RAISE(ABORT, 'Tarifa histórica imutável');
END;
CREATE TRIGGER tarifa_insert BEFORE INSERT ON tarifa
WHEN EXISTS (SELECT 1 FROM estadia WHERE date(entrada) >= NEW.inicio)
BEGIN SELECT RAISE(ABORT, 'Tarifa retroativa afeta estadias existentes'); END;
CREATE TRIGGER contrato_update BEFORE UPDATE ON contrato BEGIN
 SELECT RAISE(ABORT, 'Contrato histórico imutável');
END;
CREATE TRIGGER contrato_delete BEFORE DELETE ON contrato BEGIN
 SELECT RAISE(ABORT, 'Contrato histórico imutável');
END;
CREATE TRIGGER contrato_insert BEFORE INSERT ON contrato
WHEN EXISTS (SELECT 1 FROM estadia WHERE placa=NEW.placa AND date(entrada) BETWEEN NEW.inicio AND NEW.fim)
BEGIN SELECT RAISE(ABORT, 'Contrato retroativo afeta estadias existentes'); END;
CREATE TRIGGER estadia_update BEFORE UPDATE ON estadia
WHEN NEW.placa != OLD.placa OR NEW.entrada != OLD.entrada OR OLD.saida IS NOT NULL
BEGIN SELECT RAISE(ABORT, 'Entrada e estadia encerrada são históricas'); END;
CREATE TRIGGER estadia_insert BEFORE INSERT ON estadia
WHEN NOT EXISTS (SELECT 1 FROM tarifa WHERE inicio <= date(NEW.entrada))
BEGIN SELECT RAISE(ABORT, 'Cadastre uma tarifa anterior à entrada'); END;
COMMIT;
