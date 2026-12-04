# language: es
@EP03 @HU08 @funcional
Característica: HU08 Creación de un lote de equipos
  Como empresa generadora de RAEE
  Quiero crear un lote con varios equipos dados de baja
  Para registrarlos juntos en una sola operación

  @positivo
  Escenario: Creación de un lote con equipos
    Dado que la empresa tiene los siguientes equipos dados de baja:
      | equipo    | cantidad |
      | Monitor   | 2        |
      | Impresora | 1        |
    Cuando la empresa agrega los equipos a un lote y lo guarda
    Entonces el lote muestra el detalle de los equipos
    Y el total del lote es 3

  @negativo
  Escenario: Lote sin equipos
    Dado que la empresa abrió la creación de un lote
    Cuando la empresa intenta guardar el lote sin equipos
    Entonces el sistema no crea el lote
    Y la pantalla muestra el mensaje "Agregue al menos un equipo"

  @positivo
  Esquema del escenario: Eliminación de un equipo del lote
    Dado que el lote tiene <total inicial> equipos
    Cuando la empresa elimina un "<equipo>" y guarda los cambios
    Entonces el total del lote es <total final>

    Ejemplos:
      | total inicial | equipo    | total final |
      | 3             | Impresora | 2           |
      | 2             | Monitor   | 1           |
