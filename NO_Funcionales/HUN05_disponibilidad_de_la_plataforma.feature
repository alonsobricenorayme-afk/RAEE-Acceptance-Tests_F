# language: es
@HUN05 @no_funcional @disponibilidad
Característica: HUN05 Disponibilidad de la plataforma
  Como usuario registrado de RAEE Track
  Quiero que la plataforma esté disponible cuando la necesite
  Para registrar o consultar mis entregas

  Antecedentes:
    Dado que un monitor verifica la plataforma cada 5 minutos durante un mes de 30 días
    Y que el mantenimiento programado se avisa con al menos 24 horas de anticipación

  @verificable
  Esquema del escenario: Cálculo de la disponibilidad mensual
    Dado que el monitor registró <caída no programada> de caída no programada
    Y <mantenimiento> de mantenimiento programado
    Cuando se calcula la disponibilidad mensual sin contar el mantenimiento programado
    Entonces la disponibilidad es de <disponibilidad>
    Y el requisito de 99 % como mínimo "<resultado>"

    Ejemplos:
      | caída no programada | mantenimiento | disponibilidad | resultado |
      | 5 h                 | 0 h           | 99,31 %        | se cumple |
      | 7 h 12 min          | 4 h           | 99,00 %        | se cumple |
      | 8 h                 | 0 h           | 98,89 %        | no se cumple |
