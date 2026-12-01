# Testes unitários

Os testes unitários executáveis do backend estão nesta pasta:

- `test_compatibility.py`: compatibilidade ABO/Rh, normalização e elegibilidade.
- `test_ml_pipeline.py`: geração de dados, artefato/modelo, ranking e contratos já existentes.

Execução a partir de `server/`:

```bash
python -m pytest tests/unit -v
```
