# language: es
@EP02 @HU02 @funcional
Característica: HU02 Consulta de peligrosidad y recomendaciones
  Como ciudadano que genera RAEE en su hogar
  Quiero ver el nivel de peligrosidad y las recomendaciones de reciclaje de mi aparato
  Para manejarlo de forma segura y entender por qué no debo botarlo

  @positivo
  Esquema del escenario: Visualización de peligrosidad y recomendaciones
    Dado que el aparato fue clasificado como "<categoría>" con peligrosidad "<peligrosidad>"
    Cuando el ciudadano abre el resultado de la clasificación
    Entonces la pantalla muestra la siguiente información:
      | dato                                        |
      | categoría                                   |
      | nivel de peligrosidad                       |
      | recomendaciones de reciclaje                |
      | razón para no botarlo a la basura común     |

    Ejemplos:
      | categoría | peligrosidad |
      | Laptop    | media        |
      | Televisor | media        |

  @positivo
  Escenario: Aparato de peligrosidad alta
    Dado que el aparato fue clasificado como "Batería de litio" con peligrosidad "alta"
    Cuando el ciudadano abre el resultado de la clasificación
    Entonces la pantalla resalta la advertencia de manejo seguro

  @negativo
  Escenario: Aparato sin clasificar
    Dado que el aparato del ciudadano aún no fue clasificado
    Cuando el ciudadano consulta su peligrosidad
    Entonces la aplicación le solicita completar primero la clasificación
