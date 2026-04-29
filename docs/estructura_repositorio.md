# Estructura del Repositorio

## Árbol recomendado
```text
nombre-del-proyecto/
├── README.md
├── docs/
│   ├── propuesta.md
│   ├── caso_de_uso.md
│   ├── estructura_repositorio.md
│   └── plan_de_pruebas.md
├── src/
│   └── main.<ext>
├── scripts/
│   └── run.sh
└── tests/
    └── test_plan.md
```

## Explicación de carpetas
- `docs/`: documentación principal de planeación, alcance y pruebas.
- `src/`: código fuente mínimo del prototipo.
- `scripts/`: script de ejecución local sin dependencias externas.
- `tests/`: evidencia de planeación de pruebas y checklist.

## Explicación de archivos
- `README.md`: instrucciones generales de la actividad.
- `docs/propuesta.md`: definición del proyecto y alcance.
- `docs/caso_de_uso.md`: historia de uso paso a paso.
- `docs/estructura_repositorio.md`: guía de organización.
- `docs/plan_de_pruebas.md`: plan detallado de pruebas.
- `src/main.<ext>`: archivo principal según lenguaje elegido.
- `scripts/run.sh`: punto de entrada para ejecutar prototipo.
- `tests/test_plan.md`: checklist breve de verificación.

## Reglas para nombrar archivos
- Usa minúsculas.
- Separa palabras con guion bajo (`_`) o guion medio (`-`) de forma consistente.
- Evita nombres ambiguos como `final`, `nuevo`, `prueba2`.

## Reglas para evitar desorden
- Mantén solo archivos necesarios para la práctica.
- Evita duplicar documentación.
- No mezcles borradores con entregables finales.
- Actualiza `README.md` si cambia la forma de ejecución.

## Nota de diseño
Mantén pocos archivos y funciones pequeñas. Prioriza claridad, trazabilidad y viabilidad sobre cantidad de código.
