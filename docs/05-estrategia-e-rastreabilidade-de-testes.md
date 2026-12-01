# 5. Estratégia de testes e rastreabilidade

## 5.1 Pirâmide de testes — implementação no backend

| Camada | Arquivos/evidência | Escopo e limite |
|---|---|---|
| Unitários | `server/tests/unit/test_compatibility.py` e `test_ml_pipeline.py` | Regras ABO/Rh, elegibilidade, geração de dados, predição e contratos/lógica já cobertos. |
| Integração HTTP | `server/tests/integration/test_api_integration.py` | Exercita rotas FastAPI por HTTP com `TestClient`, valida respostas e integra criação/listagem. Supabase é substituído por fake; não comprova integração com serviço Supabase real. |
| Fluxo ponta a ponta da API | `server/tests/e2e/test_request_review_flow.py` | Executa por HTTP o fluxo criação → fila → detalhe → aprovação e verifica o estado final. É E2E da API, não teste de navegador/frontend. |
| Não funcional | `tests/non-functional/k6-health.js` e `docs/evidencias/k6-resultado.txt` (quando presentes no repositório) | Teste de carga do endpoint `/health`; o relatório deve corresponder a uma execução real. |
| Frontend/browser | Ainda não implementado | Não há Playwright/Cypress nem teste automatizado de interação visual/login no navegador. |

## 5.2 Execução dos testes

A suíte do backend é executada na pasta `server/`:

```bash
python -m pytest -v
```

Comando de cobertura usado no CI:

```bash
python -m pytest -v --cov=main --cov=ml.compatibility --cov=ml.data_generator --cov=ml.features --cov=ml.geo --cov=ml.predictor --cov-report=term-missing --cov-fail-under=70
```

Na validação desta atualização, foram aprovados **23 testes** (19 anteriores + 3 de integração HTTP + 1 fluxo E2E da API), com **89,36% de cobertura** nos módulos selecionados pelo comando acima. A cobertura não representa todo o código do projeto: `ml/train.py` e `ml/evaluate.py` não fazem parte da medição.

Os testes de integração e E2E usam `TestClient` e um fake do Supabase. Portanto, validam o contrato HTTP e o fluxo de negócio da API sem credenciais ou acesso a banco externo; não devem ser descritos como integração real com Supabase.

## 5.3 Limitações observadas

- O fluxo E2E cobre a API, não a interface React em navegador.
- O Supabase é simulado nos testes automatizados; uma integração real exige ambiente de homologação e credenciais protegidas.
- A execução local apresentou avisos de compatibilidade do artefato serializado do modelo com a versão de scikit-learn instalada, além de avisos de nomes de features do LightGBM. Esses avisos não fizeram os testes falharem, mas devem ser tratados em uma etapa de manutenção.
- O teste K6 verifica disponibilidade/desempenho do endpoint `/health`; não representa teste de carga de todos os fluxos do sistema.

## 5.4 Partições de equivalência e análise de valor limite

| Campo/regra | Partições válidas | Partições inválidas / limites | Evidência |
|---|---|---|---|
| Tipo sanguíneo | Oito tipos ABO/Rh reconhecidos. | `XYZ`, `Não sei`, vazio; normalização do sinal de menos Unicode. | `test_compatibility.py` e teste de contrato da API. |
| Bolsas solicitadas | Inteiro de 1 a 99. | 0, negativo, 100 e texto. | Pydantic define `ge=1, le=99`; casos de fronteira dedicados ainda podem ser ampliados. |
| Top K | Inteiro de 1 a 100. | 0, 101 e texto. | Pydantic define limites; casos de fronteira dedicados ainda podem ser ampliados. |
| Idade do doador | Faixa de elegibilidade codificada. | 15 e 75 bloqueados nos testes; validar regra normativa com especialista. | Testes parametrizados existentes. |
| Peso | ≥50 kg conforme regra implementada. | 48,5 kg bloqueado. | Teste existente; confirmar regra normativa vigente. |
| Intervalo entre doações | Conforme critério implementado. | 45 dias para masculino e 75 para feminino bloqueados. | Testes parametrizados existentes. |
| Distância | Valor positivo quando informado. | Zero ou negativo. | Pydantic define `gt=0`; casos de fronteira dedicados ainda podem ser ampliados. |

## 5.5 Rastreabilidade resumida

| Requisito/fluxo | Evidência | Estado |
|---|---|---|
| Compatibilidade e elegibilidade | `server/tests/unit/test_compatibility.py` | Testado em nível unitário. |
| Dataset, modelo e ranking | `server/tests/unit/test_ml_pipeline.py` | Testado com dados gerados/artefato. |
| Health, validação e criação/listagem via HTTP | `server/tests/integration/test_api_integration.py` | Testado com Supabase simulado. |
| Criação, fila, detalhe e aprovação | `server/tests/e2e/test_request_review_flow.py` | Fluxo E2E da API testado; sem navegador. |
| Carga do health check | `tests/non-functional/k6-health.js` e relatório K6 | Confirmar que script e relatório estejam versionados no repositório final. |
| Login e interface React no navegador | Sem Playwright/Cypress | Não automatizado. |


