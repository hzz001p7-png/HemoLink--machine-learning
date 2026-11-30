# Especificação Gherkin. Os cenários descrevem comportamento esperado; não há runner BDD configurado no projeto.
Feature: Autenticação de usuários
  Como usuário do Gota Certa
  Quero autenticar minha conta
  Para acessar as funcionalidades permitidas

  @parcial @sem_teste_frontend
  Scenario: Entrar com credenciais válidas
    Given que o usuário possui uma conta ativa no Supabase Auth
    When informa e-mail e senha válidos na tela de login
    Then o Supabase deve autenticar a conta
    And a aplicação deve carregar a sessão do usuário

  @parcial
  Scenario: Impedir acesso sem sessão
    Given que não existe sessão autenticada
    When o usuário tenta abrir o painel
    Then a aplicação deve apresentar a tela de login

  @pendente
  Scenario: Restringir funcionalidades por papel
    Given que o usuário está autenticado com papel de solicitante
    When tenta executar uma operação exclusiva da equipe clínica
    Then a API deve negar a operação com resposta de autorização adequada
