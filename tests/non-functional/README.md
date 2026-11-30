# Teste não funcional — carga com K6

Este script atende ao planejamento de um teste de carga simples do endpoint `GET /health`.

Pré-requisitos: K6 instalado e API FastAPI ativa em ambiente de teste.

```bash
k6 run tests/non-functional/k6-health.js
```

Outro endereço:

```bash
k6 run -e BASE_URL=https://SEU-AMBIENTE tests/non-functional/k6-health.js
```

Parâmetros: 20 usuários virtuais por 2 minutos. Limites definidos: p95 inferior a 2.500 ms e taxa de falhas inferior a 1%. O arquivo é um roteiro pronto, **não uma evidência de execução**. Após executar, salvar o resultado real em `docs/evidencias/k6-resultado.txt` e registrar ambiente/data. Não usar dados reais de pacientes/doadores.
