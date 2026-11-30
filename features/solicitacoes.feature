Feature: Gestão de solicitações de hemocomponentes
  Como instituição solicitante
  Quero cadastrar e acompanhar solicitações
  Para organizar a demanda por hemocomponentes

  @backend_validado @frontend_pendente
  Scenario: Cadastrar solicitação com dados válidos
    Given que a API está conectada ao Supabase
    And o tipo sanguíneo informado é válido
    When envio uma solicitação com componente, bolsas, urgência e local válidos
    Then a API deve persistir o pedido
    And deve retornar o pedido com identificador e candidatos calculados

  @backend_validado
  Scenario: Rejeitar tipo sanguíneo inválido
    Given que a API está disponível
    When envio uma solicitação com tipo sanguíneo "XYZ"
    Then a API deve responder com status 422

  @parcial
  Scenario: Filtrar solicitações por urgência
    Given que existem solicitações de diferentes níveis de urgência
    When consulto a listagem com filtro "emergencia"
    Then a API deve retornar somente pedidos de emergência

  @pendente_frontend
  Scenario: Enviar o formulário da interface para a API
    Given que o usuário autenticado preenche os campos do formulário
    When seleciona "Enviar para revisão clínica"
    Then a interface deve enviar os dados para POST /api/solicitacoes
    And deve exibir o número retornado pela API
