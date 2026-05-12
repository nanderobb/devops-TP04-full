# TP04 — Redes y YAML

## Entregables

### 1. YAML multi-entorno (`config/app-config.yml`)
Configuración completa para dev / staging / producción con:
- Parámetros de servidor, base de datos y caché por entorno
- Configuración de monitoreo y logging compartida
- Registro de scripts con sus schedules cron

**Validar:**
Ejecutar en bash
python3 -c "import yaml; yaml.safe_load(open('config/app-config.yml'))"

