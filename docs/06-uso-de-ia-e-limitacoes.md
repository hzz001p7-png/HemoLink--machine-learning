# 6. Uso de IA aplicada à qualidade e limitações

## 6.1 Uso documentado

Ferramenta utilizada: ChatGPT (modelo de linguagem). A IA foi empregada como apoio para:

- revisar a estrutura do repositório e identificar pontos de atenção;
- interpretar a falha do GitHub Actions relacionada à dependência `@supabase/supabase-js`;
- orientar a correção da dependência no `package.json`/`package-lock.json`;
- sugerir cenários de borda, organização da rastreabilidade e estrutura dos documentos;
- apoiar a revisão de testes e a redação de cenários BDD.

A equipe deve revisar e validar todas as sugestões antes de aceitá-las. A IA não substitui execução de testes, validação de requisitos com usuários ou revisão clínica. Não foram inseridos neste relatório resultados de entrevistas, questionários ou testes de usuários inexistentes.

## 6.2 Limites dos dados e do modelo

O backend implementa filtro determinístico de compatibilidade/elegibilidade e ranqueamento LightGBM com explicações SHAP. O conjunto de treinamento disponível é gerado/simulado. As métricas do artefato são experimentais e não demonstram desempenho com doadores reais, segurança clínica, causalidade ou generalização operacional.

## 6.3 Privacidade e segurança

Não publicar `.env`, chaves, senhas ou dados pessoais/clínicos. A ausência de segredos no Git é uma medida básica, não prova conformidade integral com LGPD. Autorização no backend, RLS, retenção, auditoria persistente e revisão de CORS precisam ser verificados antes de qualquer uso operacional.

## 6.4 Declaração de responsabilidade

O Gota Certa é um MVP acadêmico. Toda sugestão de compatibilidade é informacional e deve passar por validação humana. Nenhuma decisão transfusional ou de elegibilidade clínica deve ser tomada automaticamente pelo modelo.
