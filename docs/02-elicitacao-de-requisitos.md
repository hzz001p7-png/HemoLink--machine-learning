# 2. Elicitação e descoberta de requisitos

O enunciado exige ao menos duas técnicas formais entre entrevistas, questionários, benchmarking e personas. Para este projeto foram selecionadas **personas** e **benchmarking documental**. Não foram inventadas entrevistas, questionários, participantes ou respostas. As personas são hipóteses de projeto derivadas do escopo e das telas; o benchmarking compara descrições públicas oficiais.

## 2.1 Técnica 1 — Personas (modelagem de usuários)

**Objetivo:** explicitar perfis, objetivos e necessidades que orientam os requisitos. As personas abaixo são arquetípicas e hipotéticas, não representam pessoas entrevistadas.

| Persona | Objetivo | Necessidades | Requisitos relacionados |
|---|---|---|---|
| Solicitante institucional | Registrar e acompanhar a necessidade de hemocomponentes. | Formulário claro, urgência visível, acompanhamento do pedido e retorno de validação. | RF03–RF06; RNF01, RNF03, RNF04. |
| Profissional responsável pela revisão | Avaliar a fila e revisar candidatos sugeridos. | Compatibilidade explicável, critérios visíveis, decisão humana e histórico do pedido. | RF07–RF10; RNF02, RNF04. |
| Administrador do sistema | Compreender perfis e controlar acesso às informações. | Autenticação, permissões e rastreabilidade de acesso. | RF01–RF02, RF13–RF14; RNF02. |

**Limite metodológico:** por não haver pesquisa de campo anexada ao repositório, as personas devem ser tratadas como hipóteses iniciais para modelagem, não como resultado de entrevistas. Não foram atribuídas idades, nomes, citações ou estatísticas fictícias.

## 2.2 Técnica 2 — Benchmarking documental

**Objetivo:** observar funcionalidades divulgadas publicamente em serviços relacionados à doação de sangue e extrair referências de escopo, sem copiar fluxos clínicos ou afirmar equivalência entre os sistemas.

| Referência consultada | Funcionalidades descritas publicamente | Aprendizado aplicado ao Gota Certa |
|---|---|---|
| Hemovida / Meu SUS Digital — Ministério da Saúde | Localização de hemocentros, agendamento, acompanhamento de contribuições e convite a amigos. | Reforça a importância de localização, acompanhamento e comunicação clara no domínio de doação. O Gota Certa foca solicitações institucionais e revisão, não substitui o serviço oficial. |
| Hemodoador — Fundação HEMOAM | Agendamento, consulta de tipo sanguíneo, comprovantes, histórico de doações e informações da unidade. | Reforça a utilidade de centralizar informações do doador e do serviço; no MVP atual, as telas de doadores/perfil são demonstrativas e não implementam esses serviços reais. |

**Síntese do benchmarking:** os serviços públicos consultados priorizam a jornada do doador (localização, agendamento e histórico). O Gota Certa diferencia-se, como proposta acadêmica, por organizar solicitações de hemocomponentes e apoiar uma fila de revisão humana. Essa distinção fundamenta RF03–RF10 e evita prometer funções que não estão implementadas.

**Fontes públicas:**
- Ministério da Saúde, serviço Hemovida: https://www.gov.br/pt-br/servicos/consultar-o-guia-hemovida-para-obter-as-regras-para-doacao-de-sangue
- Fundação HEMOAM, Hemodoador: https://hemoam.am.gov.br/hemodoador/
- Ministério da Saúde, notícia sobre Hemovida: https://www.gov.br/secom/pt-br/acompanhe-a-secom/noticias/2023/11/governo-federal-lanca-aplicativo-para-incentivar-doacao-de-sangue

## 2.3 Como as técnicas alimentaram os requisitos

- Persona solicitante → requisitos de cadastro, listagem, filtro e validação de solicitação (RF03–RF06).
- Persona revisora → compatibilidade, ranking explicável e revisão humana (RF07–RF10).
- Persona administradora → autenticação, perfil e auditoria (RF01–RF02, RF13–RF14).
- Benchmarking → atenção à localização e ao acompanhamento do ciclo de solicitação, sem assumir que agendamento ou carteira de doador façam parte do MVP.

## 2.4 Limitações

O benchmarking foi documental, baseado nas descrições oficiais disponíveis nos links acima. Não houve acesso aos sistemas internos nem avaliação prática completa dos aplicativos. Personas são hipóteses. Caso a banca pergunte por validação com usuários, a equipe deve declarar que não há pesquisa de campo registrada no material analisado.
