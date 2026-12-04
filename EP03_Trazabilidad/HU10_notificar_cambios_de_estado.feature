# language: es
@EP03 @HU10 @funcional
Característica: HU10 Notificación de cambios de estado
  Como usuario de RAEE Track que entrega sus RAEE por un canal formal
  Quiero recibir una notificación cuando cambie el estado de mi entrega
  Para enterarme del avance sin tener que revisar la aplicación

  @positivo
  Esquema del escenario: Notificación por cambio de estado
    Dado que el usuario tiene las notificaciones activadas
    Y que su entrega está en la etapa "<etapa anterior>"
    Cuando el sistema registra la etapa "<etapa nueva>"
    Entonces el usuario recibe una alerta push con la etapa "<etapa nueva>"

    Ejemplos:
      | etapa anterior   | etapa nueva      |
      | Registro         | Recolección      |
      | Recolección      | Centro de Acopio |
      | Centro de Acopio | Valorización     |
      | Valorización     | Destino Final    |

  @negativo
  Escenario: Notificaciones desactivadas
    Dado que el usuario tiene las notificaciones desactivadas
    Cuando el sistema registra la etapa "Valorización" para su entrega
    Entonces el sistema no envía ninguna alerta
    Y el historial de la entrega muestra la etapa "Valorización"

  @negativo
  Escenario: Usuario sin entregas
    Dado que el usuario no tiene entregas registradas
    Cuando abre la bandeja de notificaciones
    Entonces la bandeja no muestra alertas de entregas de otros usuarios
