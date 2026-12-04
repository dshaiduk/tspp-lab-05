"""Перевірка моделі лабораторної №5. Додаткові пакети не потрібні."""
from pathlib import Path
import sqlite3

folder = Path(__file__).resolve().parent
db = sqlite3.connect(':memory:')
db.execute('PRAGMA foreign_keys = ON')
db.executescript((folder / 'schema.sql').read_text(encoding='utf-8'))
db.execute("INSERT INTO users(user_id,username,email,password_hash) VALUES(1,'test','test@example.test','demo_hash')")
db.execute("INSERT INTO projects(project_id,name,owner_user_id) VALUES(1,'Навчальний проєкт',1)")
checks = [
    ('Повторний email', "INSERT INTO users(user_id,username,email,password_hash) VALUES(2,'second','test@example.test','x')"),
    ('Пріоритет 9', "INSERT INTO tasks(task_id,project_id,title,priority) VALUES(1,1,'Задача',9)"),
    ('Відсутній проєкт', "INSERT INTO tasks(task_id,project_id,title) VALUES(2,999,'Задача')"),
    ('Термін раніше створення', "INSERT INTO tasks(task_id,project_id,title,created_at,due_date) VALUES(3,1,'Задача','2026-12-04','2026-12-01')"),
]
for name, sql in checks:
    try:
        db.execute(sql)
    except sqlite3.IntegrityError:
        print('PASS:', name, '— запис відхилено.')
    else:
        raise AssertionError(name + ': неправильний запис прийнято')
db.execute("INSERT INTO tasks(task_id,project_id,title,assignee_user_id,created_at,due_date) VALUES(4,1,'Перевірити модель',1,'2026-01-01','2026-02-01')")
for sql in (folder / 'queries.sql').read_text(encoding='utf-8').split(';'):
    if sql.strip():
        print('Результат запиту:', db.execute(sql).fetchall())
db.close()
