# language: es
@EP03 @HU04 @funcional
Característica: HU04 Generación de código QR único
  Como ciudadano que genera RAEE en su hogar
  Quiero que mi entrega genere un código QR único
  Para identificar mi aparato a lo largo de todo el proceso

  @positivo
  Escenario: Generación del QR al confirmar la entrega
    Dado que el ciudadano registró el siguiente aparato:
      | categoría | estado     | foto       |
      | Tablet    | Registrado | tablet.jpg |
    Cuando el ciudadano confirma la entrega
    Entonces el sistema genera un código QR único para la entrega
    Y el código queda vinculado a la entrega

  @negativo
  Esquema del escenario: Registro incompleto
    Dado que el ciudadano registró un aparato sin "<campo>"
    Cuando el ciudadano confirma la entrega
    Entonces el sistema no genera ningún código QR
    Y el sistema indica que falta el dato "<campo>"

    Ejemplos:
      | campo     |
      | categoría |
      | foto      |

  @negativo
  Escenario: Entrega que ya tiene código QR
    Dado que la entrega ya tiene el código QR "QR-E001"
    Cuando el ciudadano solicita un nuevo código QR
    Entonces el sistema muestra el código "QR-E001"
    Y la entrega conserva un solo código QR
