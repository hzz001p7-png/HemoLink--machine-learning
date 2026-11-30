Feature: Revisão clínica de solicitações
  Como profissional da equipe clínica
  Quero revisar candidatos e registrar uma decisão
  Para manter uma etapa de validação humana

  @backend_validado_parcial
  Scenario: Consultar fila de revisão
    Given que existem pedidos com status na_fila
    When consulto GET /api/revisao/fila
    Then a API deve retornar os pedidos pendentes ordenados por urgência

  @backend_validado
  Scenario: Aprovar pedido com checklist preenchido
    Given que existe um pedido na fila com candidatos
    When seleciono candidatos e confirmo os itens do checklist
    And envio POST /api/revisao/pedidos/{id}/aprovar
    Then o status do pedido deve mudar para aprovado
    And a API deve registrar a seleção no estado de feedback

  @pendente_teste
  Scenario: Devolver pedido para ajustes
    Given que existe um pedido na fila
    When envio POST /api/revisao/pedidos/{id}/devolver
    Then o status deve mudar para devolvido

  @pendente_teste
  Scenario: Recusar pedido
    Given que existe um pedido na fila
    When envio POST /api/revisao/pedidos/{id}/recusar
    Then o status deve mudar para recusado
