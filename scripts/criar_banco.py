"""Cria um banco novo, sem sobrescrever arquivos existentes."""
from pathlib import Path
import sqlite3
import sys

ROOT = Path(__file__).resolve().parents[1]
target = Path(sys.argv[1] if len(sys.argv) > 1 else 'estacionamento.db')
# Criação exclusiva protege um banco anterior até de sobrescrita acidental.
with target.open('xb'):
    pass
try:
    with sqlite3.connect(target) as db:
        for name in ('00-base-fornecida.sql', '01-schema.sql', '02-dados.sql'):
            db.executescript((ROOT / 'sql' / name).read_text(encoding='utf-8'))
        assert db.execute('PRAGMA integrity_check').fetchone() == ('ok',)
        assert not db.execute('PRAGMA foreign_key_check').fetchall()
except Exception:
    target.unlink(missing_ok=True)
    raise
print(f'Banco criado: {target}')
