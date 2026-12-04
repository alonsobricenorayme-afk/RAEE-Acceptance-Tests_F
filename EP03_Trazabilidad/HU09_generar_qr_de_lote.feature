# language: es
@EP03 @HU09 @funcional
Característica: HU09 Generación del QR de lote
  Como empresa generadora de RAEE
  Quiero generar un único código QR para cada lote
  Para identificarlo a lo largo de todo el proceso

  @positivo
  Esquema del escenario: Generación del QR de un lote con equipos
    Dado que la empresa tiene el lote "<lote>" con <equipos> equipos y sin código QR
    Cuando la empresa solicita generar el QR del lote
    Entonces el sistema genera un código QR único asociado al lote "<lote>"

    Ejemplos:
      | lote  | equipos |
      | L-001 | 3       |
      | L-002 | 1       |

  @negativo
  Escenario: Lote que ya tiene código QR
    Dado que el lote "L-001" ya tiene el código QR "QR-L001"
    Cuando la empresa intenta generar otro código QR para el mismo lote
    Entonces el sistema muestra el código "QR-L001"
    Y el lote conserva un solo código QR

  @negativo
  Escenario: Lote sin equipos
    Dado que la empresa tiene el lote "L-003" sin equipos
    Cuando la empresa intenta generar su código QR
    Entonces el sistema no genera el código QR
    Y la pantalla indica que debe agregar al menos un equipo
