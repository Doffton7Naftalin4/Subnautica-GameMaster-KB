#!/usr/bin/env python3
"""Smoke-test the SQLite schema using Python's sqlite3 (FTS5 must be enabled)."""
from pathlib import Path
import sqlite3
import tempfile

SCHEMA = Path(__file__).resolve().parents[1] / "database" / "schema_v2.sql"

def main() -> None:
    sql = SCHEMA.read_text(encoding="utf-8")
    with tempfile.TemporaryDirectory() as tmp:
        db = sqlite3.connect(Path(tmp) / "smoke.db")
        db.execute("PRAGMA foreign_keys=ON")
        db.executescript(sql)
        game_id = db.execute("SELECT id FROM games WHERE code='SN'").fetchone()[0]
        cur = db.execute(
            """INSERT INTO entities(game_id,entity_type,canonical_name,short_description)
               VALUES(?,?,?,?)""",
            (game_id, "item", "Тестовый сканер", "Проверка полнотекстового поиска"),
        )
        entity_id = cur.lastrowid
        db.execute("INSERT INTO aliases(entity_id,alias,language) VALUES(?,?,?)",
                   (entity_id, "test scanner", "en"))
        rows = db.execute(
            "SELECT entity_id FROM search WHERE search MATCH ?",
            ('"test scanner"',),
        ).fetchall()
        assert rows and int(rows[0][0]) == entity_id, "FTS alias insert failed"

        db.execute("UPDATE entities SET canonical_name=? WHERE id=?",
                   ("Обновлённый тестовый сканер", entity_id))
        rows = db.execute(
            "SELECT entity_id FROM search WHERE search MATCH ?",
            ('"Обновлённый тестовый сканер"',),
        ).fetchall()
        assert rows and int(rows[0][0]) == entity_id, "FTS entity update failed"

        db.execute("DELETE FROM entities WHERE id=?", (entity_id,))
        assert db.execute("SELECT count(*) FROM search WHERE entity_id=?",
                          (str(entity_id),)).fetchone()[0] == 0, "FTS delete failed"

        integrity = db.execute("PRAGMA integrity_check").fetchone()[0]
        assert integrity == "ok", integrity
        fk_errors = db.execute("PRAGMA foreign_key_check").fetchall()
        assert not fk_errors, fk_errors
        print("OK: schema, FTS5 insert/update/delete, foreign keys, integrity_check")
        db.close()

if __name__ == "__main__":
    main()
