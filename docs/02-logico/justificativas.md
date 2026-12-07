# Modelo lógico

![Modelo lógico](modelo.svg)

Fonte editável: [modelo.dot](modelo.dot), projeto textual Graphviz. Cada quadro mostra as colunas e indica PK e FK. UNIQUE e demais restrições estão no físico.

## Esquema relacional

* **marca** (cod_marca [PK], nome).
* **modelo** (cod_modelo [PK], nome, carroceria, cod_marca).
  FK: `cod_marca` → `marca(cod_marca)`.
* **estacionamento** (id [PK], nome, endereco, capacidade).
* **funcionario** (id [PK], nome, matricula).
* **cliente** (id [PK], nome, codigo).
* **veiculo** (placa [PK], cod_modelo, cliente_id).
  FK: `cliente_id` → `cliente(id)`.
  FK: `cod_modelo` → `modelo(cod_modelo)`.
* **tarifa** (id [PK], inicio, valor_hora_centavos).
* **loja** (id [PK], nome, codigo).
* **contrato** (id [PK], cliente_id, placa, inicio, fim, valor_mensal_centavos).
  FK: `placa` → `veiculo(placa)`.
  FK: `cliente_id` → `cliente(id)`.
* **mensalidade** (id [PK], contrato_id, ano, mes, vencimento, data_pagamento).
  FK: `contrato_id` → `contrato(id)`.
* **estadia** (id [PK], placa, funcionario_id, entrada, saida, loja_id).
  FK: `loja_id` → `loja(id)`.
  FK: `funcionario_id` → `funcionario(id)`.
  FK: `placa` → `veiculo(placa)`.
* **pagamento** (estadia_id [PK], forma, valor_centavos, funcionario_id).
  FK: `funcionario_id` → `funcionario(id)`.
  FK: `estadia_id` → `estadia(id)`.
* **ocorrencia** (id [PK], data_hora, tipo, descricao, estadia_id, funcionario_id).
  FK: `funcionario_id` → `funcionario(id)`.
  FK: `estadia_id` → `estadia(id)`.

## Transformação

Entidades viram tabelas. Os relacionamentos 1:N viram FKs no lado N; os opcionais usam NULL. O relacionamento estadia–pagamento é 1:0..1 e usa PK compartilhada em pagamento. Competência composta no conceitual vira ano e mês. Valores monetários viram centavos inteiros. Marca e modelo são importados da base sem alterações. Estacionamento é uma entidade única, sem FK redundante nas estadias. Tarifa aplicável e classificação são derivadas, sem relacionamentos armazenados; views não são novas entidades. Não há vagas individuais nem tabela de tipo de estadia.
