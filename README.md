# Personajes y misiones en Prolog

¿Qué misiones puede aceptar Elara en el nivel 5? Esta base de conocimiento representa personajes, misiones e inventarios mediante hechos. Las reglas permiten consultar esos datos y generar reportes.

## Capturas / Demo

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
|---|---|
| Commits al añadir este README | 2 |
| Issues / PRs fusionados | [Issues](https://github.com/brichang625/videojuego/issues) · [PRs fusionados](https://github.com/brichang625/videojuego/pulls?q=is%3Apr+is%3Amerged) |
| Cobertura de pruebas | Sin medir |
| Verificación manual | 3 consultas comprobadas |
| Última actualización | 2026-12-16 |

## Reflexión y Aprendizajes

Separar los hechos de las reglas permite consultar otra misión con solo cambiar el identificador. La búsqueda de objetos compartidos muestra cómo una misma variable relaciona dos listas mediante `member/2`.

La regla `puede_aceptar/2` solo compara niveles. Por ejemplo, Rin supera el nivel de la misión m2, pero le falta el escudo. Una mejora sería comprobar cada objeto de `requiere/2` antes de generar el reporte.
