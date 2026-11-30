Feature: Consulta de doadores
  Como usuário autorizado
  Quero localizar doadores por filtros
  Para visualizar candidatos potenciais

  @demonstrativo @integracao_pendente
  Scenario: Filtrar catálogo por tipo sanguíneo
    Given que o usuário abriu a tela de doadores demonstrativa
    When seleciona um tipo sanguíneo
    Then a lista local deve exibir os registros compatíveis com o filtro visual

  @pendente
  Scenario: Consultar doadores persistidos no backend
    Given que existem doadores cadastrados no Supabase
    When o usuário aplica filtros de município, tipo e disponibilidade
    Then a interface deve consultar um endpoint autenticado
    And deve apresentar somente dados permitidos ao papel do usuário
