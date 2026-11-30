# 3. Backlog priorizado — MoSCoW

O backlog delimita o MVP acadêmico e distingue o que está implementado do que é parcial ou demonstrativo. As prioridades são proposta de escopo e devem ser ratificadas pela equipe.

| ID | História resumida | Prioridade | Situação no pacote |
|---|---|---|---|
| US01 | Como usuário, quero autenticar para acessar o sistema. | Must | Parcial: Supabase Auth no frontend; autorização no backend não comprovada. |
| US02 | Como solicitante, quero cadastrar uma solicitação com dados obrigatórios. | Must | Parcial: endpoint existe; formulário não o chama. |
| US03 | Como solicitante, quero consultar e ordenar solicitações por urgência. | Must | Parcial: API/tela existem; estado inicial/em memória. |
| US04 | Como equipe, quero identificar candidatos compatíveis e elegíveis. | Must | Implementado no serviço experimental; dados simulados e validação clínica externa não demonstrada. |
| US05 | Como profissional revisor, quero consultar a fila e registrar decisão humana. | Must | Endpoints/tela existem; persistência e cobertura de todos os estados são parciais. |
| US06 | Como usuário autorizado, quero consultar doadores por filtros. | Should | Tela demonstrativa; integração real pendente. |
| US07 | Como administrador, quero consultar perfil e permissões. | Should | Tela demonstrativa; autorização real pendente. |
| US08 | Como responsável, quero consultar histórico de acessos. | Should | Tela demonstrativa; API de auditoria não encontrada. |
| US09 | Como equipe, quero registrar o desfecho de contato com candidato. | Could | Endpoint existe; armazenamento em memória. |
| US10 | Como equipe, quero acompanhar qualidade e segurança do sistema. | Could | CI implementado; teste não funcional precisa ser executado e evidenciado. |
| US11 | Como doador, quero receber notificações automáticas. | Won't have | Fora do MVP entregue; requer consentimento, infraestrutura e definição operacional. |

## Critério MoSCoW

- **Must have:** necessário ao fluxo central de solicitação, compatibilidade e revisão.
- **Should have:** importante, mas pode ser demonstrado como evolução sem bloquear o núcleo.
- **Could have:** desejável e postergável.
- **Won't have (nesta entrega):** explicitamente fora do escopo atual.

## Recorte do MVP

O MVP prioriza autenticação, consulta/criação de solicitações via API, compatibilidade/ranqueamento experimental e revisão humana. O status parcial das telas de cadastro, doadores, perfil e auditoria deve ser declarado na demonstração. A classificação Must não significa que toda a funcionalidade esteja concluída; ela indica prioridade de negócio.
