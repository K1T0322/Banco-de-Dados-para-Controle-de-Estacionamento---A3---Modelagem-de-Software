PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS ocorrencia;
DROP TABLE IF EXISTS pagamento;
DROP TABLE IF EXISTS estadia;
DROP TABLE IF EXISTS mensalidade;
DROP TABLE IF EXISTS contrato;
DROP TABLE IF EXISTS veiculo;
DROP TABLE IF EXISTS tarifa;
DROP TABLE IF EXISTS loja_conveniada;
DROP TABLE IF EXISTS cliente;
DROP TABLE IF EXISTS funcionario;
DROP TABLE IF EXISTS estacionamento;

CREATE TABLE estacionamento (
  cod_estacionamento INTEGER PRIMARY KEY CHECK (cod_estacionamento = 1),
  nome               TEXT    NOT NULL,
  logradouro         TEXT    NOT NULL,
  numero             TEXT    NOT NULL,
  bairro             TEXT    NOT NULL,
  cidade             TEXT    NOT NULL,
  uf                 TEXT    NOT NULL CHECK (length(uf) = 2),
  capacidade_maxima  INTEGER NOT NULL CHECK (capacidade_maxima > 0)
);

CREATE TABLE funcionario (
  cod_funcionario INTEGER PRIMARY KEY,
  nome            TEXT NOT NULL,
  matricula       TEXT NOT NULL UNIQUE,
  cargo           TEXT NOT NULL
);

CREATE TABLE cliente (
  cod_cliente INTEGER PRIMARY KEY,
  nome        TEXT NOT NULL,
  cpf         TEXT NOT NULL UNIQUE,
  telefone    TEXT,
  email       TEXT
);

CREATE TABLE loja_conveniada (
  cod_loja INTEGER PRIMARY KEY,
  nome     TEXT NOT NULL,
  cnpj     TEXT NOT NULL UNIQUE
);

CREATE TABLE tarifa (
  cod_tarifa      INTEGER PRIMARY KEY,
  valor_hora      REAL NOT NULL CHECK (valor_hora > 0),
  inicio_vigencia TEXT NOT NULL UNIQUE
                  CHECK (inicio_vigencia = date(inicio_vigencia))
);

CREATE TABLE veiculo (
  placa       TEXT PRIMARY KEY CHECK (length(placa) = 7),
  cod_modelo  INTEGER NOT NULL,
  cod_cliente INTEGER,
  FOREIGN KEY (cod_modelo)  REFERENCES modelo  (cod_modelo),
  FOREIGN KEY (cod_cliente) REFERENCES cliente (cod_cliente)
);

CREATE TABLE contrato (
  cod_contrato INTEGER PRIMARY KEY,
  cod_cliente  INTEGER NOT NULL,
  placa        TEXT    NOT NULL,
  data_inicio  TEXT    NOT NULL CHECK (data_inicio = date(data_inicio)),
  data_fim     TEXT    NOT NULL CHECK (data_fim = date(data_fim)),
  valor_mensal REAL    NOT NULL CHECK (valor_mensal > 0),
  CHECK (data_fim >= data_inicio),
  FOREIGN KEY (cod_cliente) REFERENCES cliente (cod_cliente),
  FOREIGN KEY (placa)       REFERENCES veiculo (placa)
);

CREATE TABLE mensalidade (
  cod_mensalidade  INTEGER PRIMARY KEY,
  cod_contrato     INTEGER NOT NULL,
  competencia_mes  INTEGER NOT NULL CHECK (competencia_mes BETWEEN 1 AND 12),
  competencia_ano  INTEGER NOT NULL CHECK (competencia_ano >= 2000),
  data_vencimento  TEXT    NOT NULL CHECK (data_vencimento = date(data_vencimento)),
  data_pagamento   TEXT             CHECK (data_pagamento = date(data_pagamento)),
  UNIQUE (cod_contrato, competencia_ano, competencia_mes),
  FOREIGN KEY (cod_contrato) REFERENCES contrato (cod_contrato)
);

CREATE TABLE estadia (
  cod_estadia         INTEGER PRIMARY KEY,
  placa               TEXT    NOT NULL,
  cod_funcionario     INTEGER NOT NULL,
  data_hora_entrada   TEXT    NOT NULL
                      CHECK (data_hora_entrada = datetime(data_hora_entrada)),
  data_hora_saida     TEXT
                      CHECK (data_hora_saida = datetime(data_hora_saida)),
  cod_loja            INTEGER,
  CHECK (data_hora_saida IS NULL OR data_hora_saida > data_hora_entrada),
  FOREIGN KEY (placa)           REFERENCES veiculo         (placa),
  FOREIGN KEY (cod_funcionario) REFERENCES funcionario     (cod_funcionario),
  FOREIGN KEY (cod_loja)        REFERENCES loja_conveniada (cod_loja)
);

CREATE TABLE pagamento (
  cod_pagamento   INTEGER PRIMARY KEY,
  cod_estadia     INTEGER NOT NULL UNIQUE,
  cod_funcionario INTEGER NOT NULL,
  forma_pagamento TEXT    NOT NULL
                  CHECK (forma_pagamento IN ('dinheiro', 'debito', 'credito', 'pix')),
  valor           REAL    NOT NULL CHECK (valor > 0),
  data_hora       TEXT    NOT NULL CHECK (data_hora = datetime(data_hora)),
  FOREIGN KEY (cod_estadia)     REFERENCES estadia     (cod_estadia),
  FOREIGN KEY (cod_funcionario) REFERENCES funcionario (cod_funcionario)
);

CREATE TABLE ocorrencia (
  cod_ocorrencia  INTEGER PRIMARY KEY,
  data_hora       TEXT    NOT NULL CHECK (data_hora = datetime(data_hora)),
  tipo            TEXT    NOT NULL
                  CHECK (tipo IN ('Ticket extraviado', 'Veículo mal estacionado',
                                  'Colisão leve', 'Outros')),
  descricao       TEXT    NOT NULL,
  cod_estadia     INTEGER NOT NULL,
  cod_funcionario INTEGER NOT NULL,
  FOREIGN KEY (cod_estadia)     REFERENCES estadia     (cod_estadia),
  FOREIGN KEY (cod_funcionario) REFERENCES funcionario (cod_funcionario)
);

CREATE INDEX idx_veiculo_cliente     ON veiculo     (cod_cliente);
CREATE INDEX idx_veiculo_modelo      ON veiculo     (cod_modelo);
CREATE INDEX idx_contrato_placa      ON contrato    (placa, data_inicio, data_fim);
CREATE INDEX idx_estadia_placa       ON estadia     (placa);
CREATE INDEX idx_estadia_entrada     ON estadia     (data_hora_entrada);
CREATE INDEX idx_estadia_loja        ON estadia     (cod_loja);

CREATE INDEX idx_estadia_abertas     ON estadia     (placa) WHERE data_hora_saida IS NULL;
CREATE INDEX idx_ocorrencia_estadia  ON ocorrencia  (cod_estadia);
