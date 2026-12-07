"""Verifica a entrega usando apenas a biblioteca padrão do Python."""
from pathlib import Path
import re
import sqlite3

ROOT = Path(__file__).resolve().parents[1]
db = sqlite3.connect(':memory:')
for name in ('00-base-fornecida.sql', '01-schema.sql', '02-dados.sql'):
    db.executescript((ROOT / 'sql' / name).read_text(encoding='utf-8'))
assert db.execute('PRAGMA foreign_keys').fetchone() == (1,)
assert db.execute('PRAGMA integrity_check').fetchone() == ('ok',)
assert db.execute('PRAGMA foreign_key_check').fetchall() == []

def scalar(sql):
    return db.execute(sql).fetchone()[0]

minimums = {'marca':17, 'modelo':77, 'estacionamento':1, 'funcionario':3,
            'cliente':5, 'veiculo':15, 'tarifa':2, 'contrato':3,
            'mensalidade':6, 'loja':3, 'estadia':30, 'ocorrencia':5}
for table, minimum in minimums.items():
    assert scalar(f'SELECT count(*) FROM {table}') >= minimum, table
assert scalar('SELECT capacidade FROM estacionamento') == 80
assert scalar('SELECT count(DISTINCT cod_modelo) FROM veiculo') >= 5
assert scalar('SELECT count(DISTINCT m.cod_marca) FROM veiculo v JOIN modelo m USING(cod_modelo)') >= 3
assert scalar('SELECT count(*) FROM veiculo WHERE cliente_id IS NULL') >= 3
assert scalar('SELECT count(DISTINCT cliente_id) FROM contrato') >= 3
assert scalar("SELECT count(*) FROM contrato WHERE fim < '2024-03-04'") >= 1
assert scalar('SELECT count(*) FROM mensalidade WHERE data_pagamento IS NOT NULL') >= 2
assert scalar('SELECT count(*) FROM mensalidade WHERE data_pagamento IS NULL') >= 2
assert scalar('SELECT count(*) FROM estadia WHERE saida IS NULL') >= 3
assert scalar('SELECT count(DISTINCT date(entrada)) FROM estadia') >= 3
assert scalar("SELECT count(*) FROM v_estadia WHERE tipo='mensalista'") >= 5
assert scalar("SELECT count(*) FROM estadia WHERE saida IS NOT NULL AND (strftime('%s',saida)-strftime('%s',entrada)) % 3600 != 0") >= 3
assert scalar('SELECT count(*) FROM estadia WHERE loja_id IS NOT NULL') >= 6
assert scalar('SELECT count(*) FROM loja l WHERE NOT EXISTS (SELECT 1 FROM estadia e WHERE e.loja_id=l.id)') >= 1
assert scalar('SELECT count(DISTINCT forma) FROM pagamento') == 4
assert scalar('SELECT count(DISTINCT tipo) FROM ocorrencia') >= 2
assert scalar('SELECT count(*) FROM v_cobranca c LEFT JOIN pagamento p ON p.estadia_id=c.estadia_id WHERE p.estadia_id IS NULL OR p.valor_centavos != c.devido_centavos') == 0
assert scalar("SELECT count(*) FROM pagamento p JOIN v_estadia e ON e.id=p.estadia_id WHERE e.tipo='mensalista' OR e.saida IS NULL") == 0
assert scalar("SELECT count(*) FROM mensalidade m JOIN contrato c ON c.id=m.contrato_id WHERE date(printf('%04d-%02d-01',m.ano,m.mes))>c.fim OR date(printf('%04d-%02d-01',m.ano,m.mes),'+1 month','-1 day')<c.inicio") == 0
# Compara todas as linhas e cabeçalhos aos resultados publicados no SQL.
source = (ROOT / 'sql/03-consultas.sql').read_text(encoding='utf-8')
blocks = re.split(r'-- \d{2}\. ', source)[1:]
assert len(blocks) == 17
queries = []
for number, block in enumerate(blocks, 1):
    _, body = block.split('\n', 1)
    query, expected = body.split('-- Resultado esperado:', 1)
    cursor = db.execute(query)
    result = cursor.fetchall()
    actual = [' | '.join(c[0] for c in cursor.description)]
    actual += [' | '.join(str(x) for x in row) for row in result]
    if not result:
        actual += ['(vazio: 0 linhas)']
    published = [line[3:] for line in expected.splitlines() if line.startswith('-- ')]
    assert actual == published, f'Consulta {number}: resultado divergente'
    queries.append(query)
assert db.execute(queries[15]).fetchall() == []
assert db.execute(queries[16]).fetchall() == []

def rejects(statement):
    db.execute('SAVEPOINT negative')
    try:
        db.execute(statement)
    except sqlite3.IntegrityError:
        pass
    else:
        raise AssertionError(f'Operação inválida aceita: {statement}')
    finally:
        db.execute('ROLLBACK TO negative')
        db.execute('RELEASE negative')

rejects("INSERT INTO veiculo VALUES ('FIC9999',99999,NULL)")
rejects("INSERT INTO funcionario VALUES (99,'Outro','FUN-001')")
rejects("UPDATE estacionamento SET capacidade=0")
rejects("INSERT INTO estadia VALUES (99,'FIC0004',1,'2024-03-10 10:00:00','2024-03-10 09:00:00',NULL)")
rejects("INSERT INTO pagamento VALUES (1,'PIX',1000,1)")  # Mensalista.
rejects("INSERT INTO pagamento VALUES (28,'PIX',1000,1)")  # Aberta.
rejects("UPDATE pagamento SET valor_centavos=1 WHERE estadia_id=3")
rejects("UPDATE pagamento SET forma='boleto' WHERE estadia_id=3")
rejects("INSERT INTO tarifa VALUES (3,'2024-03-05',900)")  # Retroativa.
rejects("UPDATE tarifa SET valor_hora_centavos=900 WHERE id=1")
rejects("UPDATE contrato SET fim='2024-04-30' WHERE id=1")
# RN05/RN14 devem ser detectáveis, sem bloqueio na gravação.
db.execute('SAVEPOINT audits')
db.execute("INSERT INTO estadia VALUES (99,'FIC0008',1,'2024-03-07 10:00:00',NULL,NULL)")
assert db.execute(queries[15]).fetchall() == [('FIC0008', 2)]
db.execute("INSERT INTO contrato VALUES (99,3,'FIC0003','2024-01-01','2024-01-31',28000)")
assert db.execute(queries[16]).fetchall() == [('FIC0003', 3, 99)]
db.execute('ROLLBACK TO audits')
db.execute('RELEASE audits')
# Fronteiras de cobrança e fim contratual inclusivo, sem mexer nos dados entregues.
db.execute('SAVEPOINT boundaries')
for identifier, entry, departure, expected in [
    (101,'2024-03-08 10:00:00','2024-03-08 10:00:01',700),
    (102,'2024-03-08 10:00:00','2024-03-08 11:00:00',700),
    (103,'2024-03-08 10:00:00','2024-03-08 11:00:01',1400),
]:
    db.execute('INSERT INTO estadia VALUES (?,\'FIC0015\',1,?,?,NULL)', (identifier,entry,departure))
    assert db.execute('SELECT devido_centavos FROM v_cobranca WHERE estadia_id=?',(identifier,)).fetchone() == (expected,)
db.execute("INSERT INTO estadia VALUES (104,'FIC0001',1,'2024-03-31 23:59:59',NULL,NULL)")
assert scalar("SELECT tipo FROM v_estadia WHERE id=104") == 'mensalista'
db.execute("INSERT INTO estadia VALUES (105,'FIC0001',1,'2024-04-01 00:00:00',NULL,NULL)")
assert scalar("SELECT tipo FROM v_estadia WHERE id=105") == 'rotativa'
db.execute('ROLLBACK TO boundaries')
db.execute('RELEASE boundaries')
print(f'OK — SQLite {sqlite3.sqlite_version}: integridade, cenários mínimos, 17 consultas, auditorias e restrições validados.')
