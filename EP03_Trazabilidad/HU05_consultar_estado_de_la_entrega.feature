# language: es
@EP03 @HU05 @funcional
Característica: HU05 Consulta del estado de la entrega
  Como ciudadano que genera RAEE en su hogar
  Quiero consultar el estado de mi entrega (Registro, Recolección, Centro de Acopio, Valorización o Destino Final)
  Para saber qué hacen realmente con mi equipo

  @positivo
  Escenario: Consulta del estado con un QR válido
    Dado que el ciudadano tiene el QR de una entrega con el siguiente historial:
      | etapa            | fecha      |
      | Registro         | 02/03/2027 |
      | Recolección      | 05/03/2027 |
      | Centro de Acopio | 06/03/2027 |
    Cuando el ciudadano escanea el código QR
    Entonces la pantalla muestra el estado actual "Centro de Acopio"
    Y la pantalla muestra las fechas de las etapas "Registro" y "Recolección"

  @negativo
  Esquema del escenario: Código QR no reconocido
    Dado que el ciudadano tiene un código "<código>" que no corresponde a ninguna entrega
    Cuando el ciudadano escanea el código
    Entonces la pantalla muestra el mensaje "El código no es válido"
    Y la pantalla no muestra datos de ninguna entrega

    Ejemplos:
      | código                   |
      | código de barras de caja |
      | QR alterado              |

  @positivo
  Escenario: Entrega en etapa inicial
    Dado que la entrega del ciudadano está en la etapa "Registro"
    Cuando el ciudadano consulta su estado
    Entonces la pantalla muestra el estado "Registro"
    Y la pantalla no muestra fechas estimadas de etapas futuras
