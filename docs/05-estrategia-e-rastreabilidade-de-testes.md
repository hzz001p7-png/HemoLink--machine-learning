# 5. Estratégia de testes, técnicas EP/BVA e rastreabilidade

## 5.1 Pirâmide e situação atual

| Nível | Evidência no repositório | Limite |
|---|---|---|
| Unitário | `server/tests/test_compatibility.py` e parte de `test_ml_pipeline.py`; funções de compatibilidade, elegibilidade e predição. | 19 testes no total, incluindo testes de funções e rotas; nem todos os módulos de ML são cobertos. |
| Integração | `test_fastapi_routes_and_frontend_contracts` chama funções/rotas FastAPI e utiliza Supabase fake em fluxo de criação. | Não é integração contra instância Supabase real nem teste HTTP completo de ponta a ponta. |
| E2E | Cenários de usuário especificados em `features/`. | Não há Playwright/Cypress configurado nem fluxo E2E executável no pacote. |
| Não funcional | Script K6 de carga preparado em `tests/non-functional/k6-health.js`. | Precisa ser executado com API ativa; não há resultado de execução anexado. |

## 5.2 Evidência de cobertura

Execução na pasta `server/`:

```bash
python -m pytest -v --cov=main --cov=ml.compatibility --cov=ml.data_generator --cov=ml.features --cov=ml.geo --cov=ml.predictor --cov-report=term-missing --cov-fail-under=70
```

Resultado reproduzido na análise do pacote: **19 passed; total de cobertura dos módulos selecionados: 88,27%**. O workflow `.github/workflows/ci.yml` executa esse limite de 70%. Não inclui `ml/train.py` e `ml/evaluate.py`.

## 5.3 Partição de Equivalência (EP) e Análise de Valor Limite (BVA)

| Campo | Partições válidas | Partições inválidas/limites a verificar | Teste existente |
|---|---|---|---|
| Tipo sanguíneo | A+, A-, B+, B-, AB+, AB-, O+, O-. | Vazio, `XYZ`, texto não reconhecido; normalização de hífen Unicode. | Há teste de tipo inválido e hífen Unicode. |
| Quantidade de bolsas | Inteiro de 1 a 99. | 0, negativo, 100, texto; limites 1 e 99. | Pydantic define `ge=1`, `le=99`; cobertura de todos os limites não comprovada. |
| `top_k` | Inteiro de 1 a 100. | 0, 101, texto; limites 1 e 100. | Pydantic define limites; casos de borda não todos comprovados. |
| Peso do doador | ≥50 kg conforme regra codificada. | 49,9 kg e abaixo; 50 kg na fronteira. | Teste bloqueia 48,5 kg; limite exato precisa ser verificado. |
| Idade | Faixa codificada no módulo de elegibilidade. | Idade abaixo/acima da faixa; fronteiras inclusivas. | Há testes de bloqueio de casos inválidos; validar limites normativos e exatos. |
| Distância máxima | Número positivo. | 0, negativo e texto; fronteira >0. | Pydantic usa `gt=0`; casos completos de fronteira não comprovados. |

A tabela é o planejamento formal EP/BVA. Não afirmar que todos os casos de borda foram executados: a coluna “teste existente” distingue o que foi localizado do que permanece planejado.

## 5.4 Matriz de rastreabilidade

| Requisitos | Evidência/teste | Estado |
|---|---|---|
| RF01–RF02 | `LoginPage.jsx`, `App.jsx` (Supabase Auth/session). | Implementação frontend; sem teste automatizado frontend. |
| RF03–RF04 | `test_fastapi_routes_and_frontend_contracts`; `SolicitacoesPage.jsx`. | Parcial; API e tela existem. |
| RF05–RF06 | `test_fastapi_routes_and_frontend_contracts`; validações Pydantic. | Endpoint testado com Supabase fake; formulário UI pendente. |
| RF07 | `test_compatibility.py` — casos RBC/plasma/plaquetas. | Testado no backend. |
| RF08 | `test_predictor_enforces_safety_and_returns_ranked_scores`; artefato/métricas. | Testado com dados simulados. |
| RF09–RF10 | `test_fastapi_routes_and_frontend_contracts`; endpoints de fila/aprovação. | Parcial; devolução/recusa e persistência não totalmente cobertas. |
| RF11 | Endpoint feedback em `main.py`. | Sem teste específico de persistência; memória local. |
| RF12–RF14 | Telas `DoadoresPage`, `PerfilPage`, `RegistroAcessosPage`. | Demonstrativo; integração real não comprovada. |

## 5.5 Teste não funcional — K6

O script `tests/non-functional/k6-health.js` está preparado para verificar o endpoint `/health`. Para executar, com a API FastAPI ativa:

```bash
k6 run tests/non-functional/k6-health.js
```

Por padrão, usa `http://localhost:8000`, 20 usuários virtuais e 2 minutos. Para outro ambiente:

```bash
k6 run -e BASE_URL=https://SEU-AMBIENTE tests/non-functional/k6-health.js
```

Critério: p95 ≤2,5 s e taxa de falhas HTTP <1%. **O script ainda precisa ser executado**; não há resultado fictício incluído neste documento. Salvar a saída real em `docs/evidencias/k6-resultado.txt` antes da entrega.
