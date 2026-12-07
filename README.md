# Banco de Dados para Controle de Estacionamento

Projeto SQLite para a atividade do Prof. Marcelo Amorim. Apenas banco de dados: sem interface ou programa de operação. Todos os cadastros pessoais e placas são fictícios.

## Baixar e executar na própria máquina

Qualquer pessoa pode reproduzir o banco localmente. Não é necessário ter conta no GitHub, token, servidor ou acesso ao computador de quem publicou.

No repositório público de qualquer integrante, escolha **Code → Download ZIP**, extraia os arquivos e abra um terminal dentro da pasta extraída, onde está este README. Se preferir usar Git:

```sh
git clone https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git
cd SEU-REPOSITORIO
```

Substitua a URL pela do repositório que deseja baixar. Depois escolha uma das opções abaixo.

### Opção 1: Python

Requer Python 3 (módulo sqlite3 da biblioteca padrão) ou CLI SQLite 3. Os scripts não são idempotentes: use sempre um banco novo. Não execute a base novamente sobre um banco populado, pois ela remove marca e modelo.

```sh
python3 scripts/validar.py
python3 scripts/criar_banco.py estacionamento.db
```

No Windows, se o comando `python3` não existir, use:

```powershell
py -3 scripts/validar.py
py -3 scripts/criar_banco.py estacionamento.db
```

O validador deve imprimir `OK`. O criador gera o arquivo `estacionamento.db` na pasta atual. É possível abrir esse arquivo no DB Browser for SQLite e executar as consultas do arquivo `sql/03-consultas.sql` na aba de execução SQL. Os scripts Python são utilitários de reprodução e verificação, não um programa de operação do estacionamento.

### Opção 2: SQLite pela linha de comando

Com a CLI `sqlite3` instalada, na raiz do repositório, use um terminal com suporte a redirecionamento `<` (Linux/macOS ou Prompt de Comando do Windows):

```sh
sqlite3 -bail estacionamento.db < sql/00-base-fornecida.sql
sqlite3 -bail estacionamento.db < sql/01-schema.sql
sqlite3 -bail estacionamento.db < sql/02-dados.sql
sqlite3 -bail -header -column estacionamento.db < sql/03-consultas.sql
```

Cada script liga as FKs na própria conexão. Os scripts devem ser executados na ordem 00, 01, 02, 03. O criador recusa sobrescrever um arquivo existente.

## Entregas

- [Conceitual: DER, legenda e projeto Graphviz](docs/01-conceitual/README.md).
- [Lógico: diagrama, esquema e transformação](docs/02-logico/README.md).
- [Físico: tipos, restrições, índices e views](docs/03-fisico/README.md).
- [Decisões nas omissões das regras](docs/decisoes.md).
- [Base fornecida](sql/00-base-fornecida.sql), [schema](sql/01-schema.sql), [dados](sql/02-dados.sql).
- [17 consultas, perguntas e resultados completos nos comentários](sql/03-consultas.sql).

Graphviz só é necessário para reeditar/exportar os diagramas; os SVG já estão incluídos. As consultas usam views criadas pelo schema e não exigem extensões do SQLite.

## Dados e resultados de referência

17 marcas, 77 modelos, 1 estacionamento de capacidade 80, 3 funcionários, 5 clientes, 15 veículos (10 sem cliente), 2 tarifas, 3 contratos, 6 mensalidades (3 pagas e 3 pendentes), 3 lojas, 30 estadias em 3 dias, 3 abertas, 6 de mensalistas, 21 pagamentos rotativos e 5 ocorrências de 2 tipos. Há 9 permanências fracionadas entre as encerradas; 8 estadias têm loja e uma loja não tem nenhuma. Contratos e estadias são exemplos históricos; “já encerrado” e “agora” não dependem do relógio na reprodução.

Tarifa em 05/03/2024: R$ 5,00/h. Capacidade livre no estado entregue: 77. Auditorias 16 e 17: zero linhas. O resultado completo de cada consulta está no próprio SQL, incluindo resultados longos sem abreviação.

## Publicação individual no GitHub

Cada integrante deve publicar estes arquivos em um repositório público da sua própria conta. Cada cópia contém toda a entrega e funciona de forma independente; não depende de um repositório central do grupo.

Cada integrante deve extrair o ZIP, criar um repositório público vazio na própria conta e executar, na pasta extraída:

```sh
git init
git add .
git commit -m "Entrega do banco de estacionamento"
git branch -M main
git remote add origin https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git
git push -u origin main
```

Substitua `SEU-USUARIO` e `SEU-REPOSITORIO` pelos dados de cada integrante. Somente quem publica precisa autenticar a própria conta para fazer o push.

Para conferir sua publicação, baixe o ZIP do seu repositório em outra pasta e siga as instruções de reprodução acima. Quem baixar não precisa de credenciais. Não inclua tokens, senhas ou caminhos absolutos da sua máquina nos arquivos.
