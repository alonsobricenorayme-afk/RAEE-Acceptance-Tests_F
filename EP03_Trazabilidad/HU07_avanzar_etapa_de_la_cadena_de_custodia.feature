# language: es
@EP03 @HU07 @funcional
Característica: HU07 Avance de etapa en la cadena de custodia
  Como gestor de un centro de acopio autorizado
  Quiero volver a escanear el QR para registrar el avance de una entrega ya recibida a la siguiente etapa (Valorización o Destino Final)
  Para mantener actualizada la cadena de custodia

  @positivo
  Esquema del escenario: Registro del avance de la entrega
    Dado que la entrega está en la etapa "<etapa actual>"
    Cuando el gestor escanea su QR y selecciona la etapa "<etapa siguiente>"
    Entonces la entrega pasa a la etapa "<etapa siguiente>"
    Y el sistema registra la fecha y la hora del cambio

    Ejemplos:
      | etapa actual     | etapa siguiente |
      | Centro de Acopio | Valorización    |
      | Valorización     | Destino Final   |

  @negativo
  Escenario: Entrega no recibida
    Dado que la entrega está en la etapa "Recolección"
    Cuando el gestor intenta registrar la etapa "Valorización"
    Entonces la entrega conserva la etapa "Recolección"
    Y la pantalla muestra el mensaje "Registre primero el ingreso de la entrega"

  @negativo
  Escenario: Entrega en destino final
    Dado que la entrega está en la etapa "Destino Final"
    Cuando el gestor intenta registrar una nueva etapa
    Entonces el sistema impide la actualización
    Y la pantalla indica que la entrega alcanzó su estado final
