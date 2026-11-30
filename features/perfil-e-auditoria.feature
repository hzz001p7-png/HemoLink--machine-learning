Feature: Perfil, permissões e auditoria
  Como administrador ou profissional autorizado
  Quero consultar permissões e eventos de acesso
  Para apoiar a governança e a proteção dos dados

  @demonstrativo
  Scenario: Exibir perfil de demonstração
    Given que o usuário abriu a tela Perfil de acesso
    When a tela é carregada no protótipo atual
    Then os dados de exemplo devem estar identificados como demonstrativos

  @pendente
  Scenario: Consultar histórico real de acessos
    Given que o backend registra eventos de acesso de forma persistente
    When um usuário autorizado abre Registro de acessos
    Then a interface deve carregar eventos reais filtrados pelo período e perfil

  @pendente
  Scenario: Bloquear consulta de auditoria para papel não autorizado
    Given que o usuário não possui permissão de auditoria
    When tenta consultar os registros de acesso
    Then a API deve responder com acesso negado
