# Modelado Dimensional Kimball con dbt Core y DuckDB

Proyecto de Analytics Engineering que implementa un **Esquema Estrella (Kimball)** sobre **524,878 transacciones** de e-commerce (*Online Retail*) utilizando **dbt Core** y **DuckDB** como motor OLAP local.

![Linaje DAG en dbt](docs/dag_dbt.png)

## Arquitectura de Capas

1. **Staging (`models/staging/stg_ventas.sql`):**
   * Materializado como **Vista**.
   * Lectura tipada explícitamente (`VARCHAR` para `invoice_no`, `stock_code`, `customer_id`) evitando errores de inferencia parcial en códigos alfanuméricos.
   * Normalización de `stock_code` (`UPPER(TRIM(...))`) y conversión de fechas y montos.

2. **Marts Kimball (`models/marts/`):**
   * Materializados como **Tablas**.
   * `dim_productos`: catálogo único deduplicado mediante `QUALIFY ROW_NUMBER() OVER (...) = 1`.
   * `dim_clientes`: clientes únicos con su país principal y clasificación (`Registrado` / `Sin Registro`).
   * `fct_ventas`: tabla de hechos transaccionales conectada a las dimensiones mediante `{{ ref('stg_ventas') }}`.

3. **Calidad y Contratos de Datos (`models/marts/schema.yml`):**
   * Tests automatizados de unicidad (`unique`), completitud (`not_null`) e integridad referencial (`relationships`) entre `fct_ventas` y ambas dimensiones.

## Cómo Ejecutarlo

1. Crear entorno e instalar dependencias:
   ```powershell
   py -m venv .venv
   .\.venv\Scripts\Activate.ps1
   pip install -r requirements.txt
   ```
2. Colocar `online_retail_clean.csv` en `data/` y ejecutar modelos + tests:
   ```powershell
   dbt build --profiles-dir .
   ```
3. Generar documentación y linaje DAG:
   ```powershell
   dbt docs generate --profiles-dir .
   dbt docs serve --profiles-dir .
   ```