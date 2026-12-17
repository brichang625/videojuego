# Personajes y misiones en Prolog

Materia: Lenguajes de Programación | Periodo: 2026-2 | Estado: Completado

## Capturas / Demo

![Vista de los resultados de ejecución](docs/screenshots/main.png)

Consultas para SWI-Prolog y resultados esperados. La consola muestra el indicador `?-`.

```prolog
?- generar_reporte('Elara', m2, Mensaje).
Mensaje = 'Elara es capaz de completar Cueva del Dragon por 120 XP'.

?- dano_acumulado(3, Total).
Total = 180.

?- mismo_objeto('Elara', 'Rin', Objeto).
Objeto = pocion.
```

El daño de tres turnos es 30 + 60 + 90. Elara y Rin tienen una poción en sus inventarios.

## Funcionalidad

- [x] Consultar personajes, misiones y objetos en `base.pl`. [Commit](https://github.com/brichang625/videojuego/commit/c3e1d6b08a9969ff8f3514038fce21274fc60740)
- [x] Calcular el daño acumulado por recursión en `ejercicio3.pl`. [Commit](https://github.com/brichang625/videojuego/commit/c3e1d6b08a9969ff8f3514038fce21274fc60740)
- [x] Comparar niveles y encontrar objetos compartidos en `ejercicio4.pl`. [Commit](https://github.com/brichang625/videojuego/commit/c3e1d6b08a9969ff8f3514038fce21274fc60740)
- [x] Fusionar inventarios y generar reportes en `pregunta.pl`. [Commit](https://github.com/brichang625/videojuego/commit/c3e1d6b08a9969ff8f3514038fce21274fc60740)

## Tecnologías

Prolog · SWI-Prolog

## Ejecución

Con SWI-Prolog instalado, ejecuta en la terminal

```bash
git clone https://github.com/brichang625/videojuego.git
cd videojuego
swipl -q -g "consult([base,pregunta,ejercicio3,ejercicio4])"
```

Prueba las consultas de la demo. Pulsa Enter para aceptar una respuesta. Para salir, escribe `halt.`. Los archivos `ejercicio1.pl` y `ejercicio2.pl` contienen hechos adicionales. Consúltalos por separado porque vuelven a definir predicados de `base.pl`.

## Métricas de Progreso

| Indicador | Valor |
|---|---:|
| [Commits totales](https://github.com/brichang625/videojuego/commits/main/) | 3 |
| [Issues](https://github.com/brichang625/videojuego/issues?q=is%3Aissue) / [PRs fusionados](https://github.com/brichang625/videojuego/pulls?q=is%3Apr+is%3Amerged) | 0 / 1 |
| Cobertura de pruebas | Sin medir |
| Última actualización | 2026-12-17 |

Rama `main`. Incluye la integración de esta documentación.

## Reflexión y Aprendizajes

- **Habilidades desarrolladas.** Aprendí a expresar relaciones como reglas y a calcular un resultado recursivo a partir de un caso base.

- **Qué funcionó bien.** Compartir la variable Objeto entre dos consultas de inventario permitió encontrar la poción de Elara y Rin sin recorrer las listas manualmente.

- **Qué se podría mejorar.** Rin supera el nivel de la misión m2, pero le falta el escudo. Ampliaría la regla de aceptación para comprobar todos los objetos requeridos.

- **Conceptos clave aplicados.** Unificación, retroceso, pertenencia a listas y recursión.
