import sys
from copy import deepcopy
from datetime import datetime, timezone
from pathlib import Path

import pytest
from fastapi.testclient import TestClient

SERVER_DIR = Path(__file__).resolve().parents[1]
if str(SERVER_DIR) not in sys.path:
    sys.path.insert(0, str(SERVER_DIR))


class _FakeSupabaseResponse:
    def __init__(self, data):
        self.data = data


class _FakeSupabaseTable:
    def __init__(self, table_name):
        self.table_name = table_name
        self.inserted_data = None

    def select(self, *_args, **_kwargs):
        return self

    def insert(self, data):
        self.inserted_data = data
        return self

    def execute(self):
        if self.table_name == "solicitacoes" and self.inserted_data is not None:
            return _FakeSupabaseResponse([{
                "id": "pedido-teste-001",
                "numero": 99001,
                "criado_em": datetime.now(timezone.utc).isoformat(),
            }])
        # Sem doadores no Supabase simulado: a aplicação utiliza o pool demonstrativo.
        return _FakeSupabaseResponse([])


class _FakeSupabase:
    def table(self, table_name):
        return _FakeSupabaseTable(table_name)


@pytest.fixture
def api_client(monkeypatch):
    import main

    initial_orders = deepcopy(main._build_initial_pedidos())
    monkeypatch.setattr(main, "_PEDIDOS_STORE", initial_orders)
    monkeypatch.setattr(
        main,
        "_NEXT_NUMERO",
        max(order["numero"] for order in initial_orders.values()) + 1,
    )
    monkeypatch.setattr(main, "_FEEDBACK_LOG", [])
    monkeypatch.setattr(main, "supabase", _FakeSupabase())

    with TestClient(main.app) as client:
        yield client
