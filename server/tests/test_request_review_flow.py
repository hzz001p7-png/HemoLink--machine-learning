"""Fluxo ponta a ponta via HTTP: criar solicitação, consultar fila e aprovar na revisão."""


def test_request_to_clinical_approval_api_flow(api_client):
    created_response = api_client.post(
        "/api/solicitacoes",
        json={
            "tipo": "O-",
            "bolsas": 2,
            "urgencia": "emergencia",
            "componente": "Concentrado de hemácias",
            "estado": "PE",
            "cidade": "Recife",
            "hospital": "Hospital de Teste E2E",
            "observacoes": "Fluxo automatizado de ponta a ponta da API",
        },
    )

    assert created_response.status_code == 200
    created = created_response.json()
    pedido_id = created["id"]
    assert created["status"] == "na_fila"
    assert created["candidatos"]

    queue_response = api_client.get("/api/revisao/fila")
    assert queue_response.status_code == 200
    assert any(item["id"] == pedido_id for item in queue_response.json()["itens"])

    detail_response = api_client.get(f"/api/revisao/pedidos/{pedido_id}")
    assert detail_response.status_code == 200
    detail = detail_response.json()
    assert detail["id"] == pedido_id
    assert detail["candidatos"]

    selected_donor = detail["candidatos"][0]["codigo"]
    approval_response = api_client.post(
        f"/api/revisao/pedidos/{pedido_id}/aprovar",
        json={
            "selecionados": [selected_donor],
            "checklist": {
                "compatibilidadeTransfusional": True,
                "elegibilidadeDoadores": True,
                "urgenciaPedido": True,
            },
        },
    )

    assert approval_response.status_code == 200
    approved = approval_response.json()
    assert approved["status"] == "aprovado"
    assert approved["etapaNome"] == "Contato em andamento"
    assert any(
        donor["codigo"] == selected_donor and donor["selecionado"]
        for donor in approved["candidatos"]
    )

    final_detail = api_client.get(f"/api/revisao/pedidos/{pedido_id}")
    assert final_detail.status_code == 200
    assert final_detail.json()["status"] == "aprovado"
