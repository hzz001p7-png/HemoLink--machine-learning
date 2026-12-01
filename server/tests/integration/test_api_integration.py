"""Testes HTTP de integração entre rotas FastAPI, validação e camada de persistência simulada."""


def test_health_endpoint_returns_service_status(api_client):
    response = api_client.get("/health")

    assert response.status_code == 200
    body = response.json()
    assert body["status"] == "ok"
    assert "modelo_ml" in body


def test_ranking_endpoint_rejects_invalid_blood_type(api_client):
    response = api_client.post(
        "/api/ml/ranquear",
        json={"tipo_sanguineo": "XYZ"},
    )

    assert response.status_code == 422
    assert "Tipo sanguíneo inválido" in response.json()["detail"]


def test_create_request_is_returned_by_http_listing(api_client):
    payload = {
        "tipo": "O-",
        "bolsas": 2,
        "urgencia": "urgente",
        "componente": "Concentrado de hemácias",
        "estado": "PE",
        "cidade": "Recife",
        "hospital": "Hospital de Teste",
        "observacoes": "Solicitação criada no teste de integração",
    }

    created = api_client.post("/api/solicitacoes", json=payload)

    assert created.status_code == 200
    created_body = created.json()
    assert created_body["tipoSanguineo"] == "O-"
    assert created_body["status"] == "na_fila"

    listing = api_client.get("/api/solicitacoes?urgencia=urgente")

    assert listing.status_code == 200
    assert any(item["id"] == created_body["id"] for item in listing.json()["itens"])
