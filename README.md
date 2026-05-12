# TP04 — Redes y YAML

## 📌 Descripción

Este proyecto corresponde al TP04 de Operaciones 1, donde se trabaja con:

- Configuración de aplicaciones mediante YAML multi-entorno
- Scripts de diagnóstico de red en Linux
- Validación de configuración usando Python

---

## 📁 Estructura del proyecto

- config/app-config.yml → configuración multi-entorno
- scripts/diagnostico-red.sh → diagnóstico de red
- scripts/verificar-config.sh → lectura del YAML
- reports/ → reportes generados por el sistema

---

## ⚙️ 1. YAML multi-entorno

El archivo `config/app-config.yml` define tres entornos:

- development
- staging
- production

Cada entorno incluye:

- configuración de servidor (host, puerto)
- cantidad de réplicas
- modo debug
- configuración de cache

Además incluye configuración compartida de monitoreo, logging y scripts automatizados.

---

## 🐍 Validación del YAML

Para validar la estructura del archivo:

```bash
python3 -c "import yaml; yaml.safe_load(open('config/app-config.yml'))"
