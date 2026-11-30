# Testes unitários — índice

Os testes unitários executáveis atuais permanecem em `server/tests/` para manter a descoberta e o comando usados pelo GitHub Actions:

- `server/tests/test_compatibility.py`: compatibilidade ABO/Rh e critérios de elegibilidade.
- `server/tests/test_ml_pipeline.py`: geração de dados, artefato/preditor e verificações de rotas/contratos.

A cobertura medida pelo CI é calculada nos módulos centrais indicados em `.github/workflows/ci.yml`.
