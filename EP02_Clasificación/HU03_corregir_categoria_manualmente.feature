# language: es
@EP02 @HU03 @funcional
Característica: HU03 Corrección manual de la categoría
  Como ciudadano que genera RAEE en su hogar
  Quiero corregir la categoría cuando la IA se equivoca o no está segura
  Para no quedar bloqueado en el proceso

  @positivo
  Esquema del escenario: Corrección por baja confianza de la clasificación
    Dado que la confianza de la clasificación del aparato es baja
    Cuando el ciudadano elige la categoría "<categoría>" de la lista
    Entonces el flujo continúa con la categoría "<categoría>"
    Y el origen de la categoría queda registrado como "MANUAL"

    Ejemplos:
      | categoría      |
      | Teléfono móvil |
      | Impresora      |

  @positivo
  Esquema del escenario: Rechazo de la categoría sugerida
    Dado que la aplicación sugiere la categoría "<sugerida>"
    Cuando el ciudadano rechaza la sugerencia y elige la categoría "<correcta>"
    Entonces el aparato queda con la categoría "<correcta>"
    Y la corrección queda registrada como "MANUAL"

    Ejemplos:
      | sugerida      | correcta   |
      | Refrigeradora | Microondas |
      | Tablet        | Laptop     |

  @negativo
  Escenario: Continuar sin seleccionar una categoría
    Dado que el ciudadano abrió la lista de categorías
    Cuando intenta continuar sin seleccionar una categoría
    Entonces la aplicación no le permite continuar
    Y la aplicación le pide seleccionar una categoría
