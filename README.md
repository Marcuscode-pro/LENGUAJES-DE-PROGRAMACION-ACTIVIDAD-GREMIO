<div align="center">

# Actividad Gremio en Prolog

Materia: Lenguajes de Programación | Periodo: 2026-2 | Estado: Completado

![Periodo](https://img.shields.io/badge/Periodo-2026--2-blue?style=flat-square) ![Estado](https://img.shields.io/badge/Estado-Completado-2ea44f?style=flat-square) ![Commits](https://img.shields.io/github/commit-activity/t/Marcuscode-pro/LENGUAJES-DE-PROGRAMACION-ACTIVIDAD-GREMIO?style=flat-square&label=Commits)

</div>

---

## Capturas / Demo

<p align="center">
  <img src="docs/screenshots/main.png" alt="Vista principal" width="750">
</p>

> Consultas ejecutadas en SWI-Prolog.

## Funcionalidad

- [x] **Base de conocimiento del gremio:** personajes, misiones, inventarios, objetos requeridos y armas definidos como hechos [Commit](https://github.com/Marcuscode-pro/LENGUAJES-DE-PROGRAMACION-ACTIVIDAD-GREMIO/commit/e4a8933)
- [x] **Ejercicio 1:** hechos `tiene/2` y consultas sobre qué objetos tiene cada persona [Commit](https://github.com/Marcuscode-pro/LENGUAJES-DE-PROGRAMACION-ACTIVIDAD-GREMIO/commit/ab66c69)

## Tecnologías

![Prolog](https://img.shields.io/badge/Prolog-E61B23?style=for-the-badge) ![SWI-Prolog](https://img.shields.io/badge/SWI--Prolog-E61B23?style=for-the-badge)

`Prolog` | `SWI-Prolog`

## Ejecución

```bash
# Instrucciones paso a paso
git clone https://github.com/Marcuscode-pro/LENGUAJES-DE-PROGRAMACION-ACTIVIDAD-GREMIO.git
cd LENGUAJES-DE-PROGRAMACION-ACTIVIDAD-GREMIO
# Abrir SWI-Prolog y cargar el archivo
swipl "EJERCICIO GREMIO (1).pl"
# Ejemplo de consulta
?- inventario('Marcos', X).
```

## Métricas de Progreso

| Indicador | Valor |
|---|---|
| Commits totales | 3 |
| Issues/PRs fusionados | 1/1 |
| Cobertura de pruebas | No aplica (sin pruebas automatizadas) |
| Última actualización | 2026-12-14 |

## Reflexión y Aprendizajes

- **Habilidades desarrolladas:** Modelar un problema con hechos y consultas en lugar de instrucciones paso a paso.
- **Qué funcionó bien:** Las consultas permiten preguntar cosas distintas a la misma base de conocimiento sin cambiar el código.
- **Qué se podría mejorar:** Agregar reglas (por ejemplo, qué personaje puede cumplir cada misión según su inventario) y dar nombres más claros a los archivos.
- **Conceptos clave aplicados de la materia:** Paradigma lógico, unificación, backtracking y listas en Prolog.
