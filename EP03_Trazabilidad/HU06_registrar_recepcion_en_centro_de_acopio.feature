# language: es
@EP03 @HU06 @funcional
Característica: HU06 Registro de recepción en el centro de acopio
  Como gestor de un centro de acopio autorizado
  Quiero escanear el QR al recibir una entrega
  Para registrar su ingreso al centro de acopio

  @positivo
  Esquema del escenario: Recepción de una entrega con QR válido
    Dado que la entrega "<entrega>" de un "<origen>" está en la etapa "Recolección"
    Cuando el gestor escanea su QR en la puerta del centro de acopio
    Entonces la entrega "<entrega>" pasa a la etapa "Centro de Acopio"
    Y el historial registra el evento de ingreso con fecha y hora

    Ejemplos:
      | entrega | origen               |
      | E-001   | ciudadano            |
      | L-001   | empresa generadora   |

  @negativo
  Escenario: Entrega ya recibida
    Dado que la entrega "E-001" ya está en la etapa "Centro de Acopio"
    Cuando el gestor escanea nuevamente su QR
    Entonces la pantalla muestra el mensaje "La entrega ya fue recibida"
    Y el historial conserva un solo evento de ingreso

  @negativo
  Escenario: QR que no corresponde a ninguna entrega
    Dado que el gestor tiene un QR que no corresponde a ninguna entrega
    Cuando intenta registrar el ingreso
    Entonces el sistema bloquea el registro
    Y la pantalla muestra el mensaje "El código no corresponde a ninguna entrega"
