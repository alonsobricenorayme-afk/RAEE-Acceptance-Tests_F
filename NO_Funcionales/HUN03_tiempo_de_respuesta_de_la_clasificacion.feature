# language: es
@HUN03 @no_funcional @rendimiento
Característica: HUN03 Tiempo de respuesta de la clasificación por foto
  Como ciudadano que genera RAEE en su hogar
  Quiero que la clasificación por foto responda rápido
  Para no esperar con la cámara en la mano

  @verificable
  Esquema del escenario: Respuesta de la clasificación en 3 segundos
    Dado que la prueba se ejecuta con las siguientes condiciones:
      | condición                  | valor                    |
      | conexión móvil             | 4G de al menos 5 Mbps    |
      | solicitudes de la prueba   | 100                      |
      | solicitudes simultáneas    | hasta 50                 |
    Y que la foto enviada pesa <tamaño>
    Cuando el equipo ejecuta la prueba de carga de la clasificación
    Entonces el sistema responde en 3 segundos o menos en el 95 % de las solicitudes

    Ejemplos:
      | tamaño |
      | 1 MB   |
      | 2 MB   |
      | 3 MB   |
