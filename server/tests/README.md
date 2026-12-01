# Suíte automatizada do backend

A suíte está organizada por nível:

- `unit/`: testes unitários da lógica de compatibilidade, elegibilidade e ML.
- `integration/`: testes HTTP das rotas e contratos da API.
- `e2e/`: fluxo ponta a ponta entre endpoints da API (criação até aprovação).

Execute a partir da pasta `server/`:

```bash
python -m pytest -v
```

Os testes de integração e E2E usam `TestClient` e um fake do Supabase. Eles não substituem um teste contra Supabase real nem um E2E de navegador.
