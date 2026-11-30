Feature: Compatibilidade e ranqueamento de doadores
  Como equipe responsável pela solicitação
  Quero receber candidatos elegíveis e ordenados
  Para apoiar a busca por doadores potenciais

  @backend_validado
  Scenario: Excluir doador incompatível para concentrado de hemácias
    Given que o pedido é para receptor O-
    And existe um doador A+ disponível
    When o motor aplica o filtro ABO/Rh
    Then o doador A+ não deve aparecer entre os candidatos elegíveis

  @backend_validado
  Scenario: Aplicar regra ABO inversa para plasma
    Given que o hemocomponente solicitado é plasma fresco congelado
    When o motor verifica a compatibilidade do doador AB com o receptor
    Then deve aplicar a regra de compatibilidade de plasma definida no módulo

  @backend_validado
  Scenario: Bloquear doador abaixo do peso mínimo configurado
    Given que o doador possui peso de 48,5 kg
    When o motor avalia a elegibilidade
    Then o doador deve ser excluído com motivo de peso abaixo de 50 kg

  @backend_validado @apoio_nao_decisao
  Scenario: Retornar ranking com explicações
    Given que existem doadores elegíveis para um pedido válido
    When solicito o ranking ao endpoint /api/ml/ranquear
    Then a API deve ordenar candidatos por score
    And deve retornar fatores explicativos quando solicitados
    And a equipe clínica deve manter a decisão final
