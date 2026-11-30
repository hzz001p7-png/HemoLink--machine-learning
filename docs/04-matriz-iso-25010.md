# 4. Matriz de qualidade — ISO/IEC 25010

As metas abaixo operacionalizam atributos de qualidade relevantes para o MVP. São **metas de aceitação propostas**, não resultados medidos, salvo quando há evidência indicada.

| Característica | Objetivo | Métrica/meta mensurável | Estado/evidência |
|---|---|---|---|
| Segurança | Proteger sessão e dados e restringir operações privilegiadas. | 0 segredos no Git; 0 vulnerabilidades críticas/altas em scan; rotas privadas com autenticação/autorização e RLS. | `.env` ignorado; autorização API/RLS e scan não comprovados. |
| Usabilidade | Tornar o cadastro e revisão compreensíveis. | ≥80% de conclusão das tarefas críticas e SUS ≥70 com pelo menos 5 participantes. | Não medido; não há teste de usuário no pacote. |
| Confiabilidade | Manter comportamento previsível e evitar perda de pedidos. | 100% dos testes CI aprovados; persistência confirmada após reinício; erros tratados sem perda silenciosa. | CI verde informado; parte do estado permanece em memória. |
| Desempenho | Responder às consultas principais em tempo adequado. | p95 ≤2,5 s para endpoints principais, com 20 usuários virtuais por 2 min. | Não medido; script K6 preparado em `tests/non-functional/`. |
| Manutenibilidade | Facilitar alteração sem regressões. | ESLint sem erros; cobertura ≥70% nos serviços centrais. | CI informado verde; cobertura medida de 88,27% no conjunto de módulos selecionado. |

## Evidências quantitativas

- 19 testes Python aprovados na execução reproduzida na análise do ZIP.
- 88,27% de cobertura nos módulos centrais incluídos no comando do CI: `main.py` (79%), `ml/compatibility.py` (94%), `ml/data_generator.py` (100%), `ml/features.py` (87%), `ml/geo.py` (69%) e `ml/predictor.py` (91%).
- A cobertura não inclui `ml/train.py` nem `ml/evaluate.py`; não divulgar 88,27% como cobertura integral do repositório.
- ESLint/build e backend CI foram informados pelo usuário como aprovados no GitHub (`All checks have passed`).
- O teste de carga, a varredura de segurança e os testes de usabilidade não têm resultado executado registrado no ZIP.

## Risco específico de ML

O arquivo `server/ml/artifacts/metrics_report.json` reporta métricas experimentais do modelo em dados gerados/simulados. Esses valores não constituem validação clínica, não demonstram generalização em hemocentros reais e não devem ser apresentados como eficácia médica.
