# 1. Visão do produto e catálogo de requisitos — Gota Certa

## 1.1 Problema e objetivo

O Gota Certa é um MVP acadêmico voltado à organização de solicitações de hemocomponentes e ao apoio à identificação de potenciais doadores. A proposta reúne uma interface web, uma API e um módulo experimental de compatibilidade/ranqueamento, mantendo uma etapa de revisão humana. O objetivo não é substituir sistemas oficiais, hemocentros ou decisões clínicas.

## 1.2 Escopo verificado no repositório

**Implementado no código:** autenticação de sessão na interface via Supabase Auth; endpoints FastAPI para saúde, metadados do modelo, ranking, feedback, solicitações e revisão; filtro determinístico ABO/Rh e critérios de elegibilidade; ranqueamento LightGBM e explicações SHAP; listagem de solicitações e revisão consumindo API.

**Parcial/demonstrativo:** formulário de nova solicitação não chama a API; telas de doadores, perfil e registro de acessos usam dados demonstrativos; estado de pedidos e feedback é parcialmente mantido em memória; não foi encontrada API de auditoria. A matriz de status deve ser entendida como leitura do pacote enviado, não como certificação de produção.

## 1.3 Requisitos funcionais (RF)

| ID | Requisito | Critério de aceite resumido | Estado observado |
|---|---|---|---|
| RF01 | Autenticar usuário por e-mail e senha. | Credenciais válidas iniciam sessão; inválidas exibem erro. | Parcial: Supabase Auth na tela de login. |
| RF02 | Recuperar/observar a sessão do usuário. | Aplicação consulta sessão existente e reage a alterações de autenticação. | Implementado no frontend. |
| RF03 | Consultar solicitações cadastradas. | API retorna lista de pedidos e seus campos de acompanhamento. | Implementado com estado inicial demonstrativo/em memória. |
| RF04 | Filtrar e ordenar solicitações por urgência/data. | Filtro restringe a lista e ordenação respeita prioridade/data. | API implementada; cobertura de fluxo parcial. |
| RF05 | Criar solicitação com tipo, bolsas, urgência, componente e local. | API valida payload e devolve pedido identificado. | Endpoint existe; formulário frontend ainda não integrado. |
| RF06 | Validar dados de entrada da solicitação. | Valores inválidos são rejeitados com erro de validação. | Implementado com Pydantic/normalização. |
| RF07 | Aplicar filtro de compatibilidade por hemocomponente e ABO/Rh. | Candidatos incompatíveis não são retornados como elegíveis. | Implementado no módulo de compatibilidade. |
| RF08 | Ranqueiar candidatos elegíveis com o modelo experimental. | Endpoint retorna candidatos ordenados e metadados/explicações disponíveis. | Implementado; treinamento usa dados simulados. |
| RF09 | Consultar fila e detalhes para revisão clínica. | API retorna pedidos pendentes e seus detalhes. | Implementado. |
| RF10 | Registrar decisão de revisão (aprovar/devolver/recusar). | Endpoint altera o status do pedido e registra a decisão. | Endpoints existem; persistência em memória. |
| RF11 | Registrar feedback sobre resultado de contato. | API recebe desfecho e associa ao pedido/doador. | Implementado em memória. |
| RF12 | Consultar catálogo de doadores com filtros. | Lista deve ser filtrável por atributos permitidos. | Interface demonstrativa; integração real não comprovada. |
| RF13 | Consultar perfil/permissões do usuário. | Exibe dados e permissões efetivas do perfil autenticado. | Tela demonstrativa; autorização real não comprovada. |
| RF14 | Consultar histórico de acessos. | Exibe eventos persistidos e acessíveis conforme papel. | Demonstrativo; endpoint de auditoria não encontrado. |

## 1.4 Requisitos não funcionais (RNF) — metas propostas

As metas são critérios mensuráveis de qualidade para validação; não devem ser apresentadas como resultados medidos sem execução.

| ID | Atributo | Meta/critério | Situação |
|---|---|---|---|
| RNF01 | Desempenho | p95 ≤ 2,5 s para `GET /health` e `GET /api/solicitacoes` com 20 VUs durante 2 min no ambiente de teste. | Não medido; script K6 preparado. |
| RNF02 | Segurança | 0 segredos versionados; 0 vulnerabilidades críticas/altas na varredura; rotas privadas protegidas por autenticação/autorização e RLS. | `.env` ignorado; autorização/RLS/scan não comprovados. |
| RNF03 | Usabilidade | Pelo menos 80% de conclusão das tarefas críticas e SUS ≥70 em avaliação com 5 ou mais participantes. | Não medido; sem coleta de usuários. |
| RNF04 | Confiabilidade | 100% dos testes do pipeline aprovados; erros de validação retornam resposta controlada; persistência deve sobreviver a reinício. | CI verde informado; persistência parcial em memória. |
| RNF05 | Manutenibilidade | ESLint sem erros; cobertura ≥70% nos serviços centrais; instruções de instalação/execução atualizadas. | CI verde informado; cobertura reproduzida de 88,27% no conjunto central. |
| RNF06 | Compatibilidade | Layout sem overflow crítico em viewport 360 px e execução validada em Chrome/Edge atuais. | Não medido formalmente. |

## 1.5 Regras de negócio (RN)

| ID | Regra observada no código | Observação |
|---|---|---|
| RN01 | A compatibilidade considera tipo ABO/Rh e hemocomponente. | Regra implementada no módulo `ml/compatibility.py`; precisa validação especializada antes de uso real. |
| RN02 | Candidatos incompatíveis/elegibilidade bloqueada não devem compor o ranking elegível. | Implementado no fluxo de compatibilidade/ranqueamento. |
| RN03 | Urgência aceita categorias normal, urgente e emergência. | Normalização no backend. |
| RN04 | Quantidade de bolsas é limitada entre 1 e 99. | Validação Pydantic no endpoint. |
| RN05 | `top_k` é limitado entre 1 e 100. | Validação Pydantic no endpoint de ranking. |
| RN06 | A recomendação do modelo não substitui revisão humana. | Limite de uso definido para o MVP acadêmico. |

## 1.6 Premissas e restrições

- Dados de treinamento e catálogo demonstrativo não representam doadores reais.
- Não inserir dados pessoais ou clínicos reais no repositório ou nos testes.
- Regras transfusionais devem ser revisadas por profissional habilitado e protocolo institucional vigente.
- O sistema é acadêmico e não está declarado apto para operação hospitalar.
