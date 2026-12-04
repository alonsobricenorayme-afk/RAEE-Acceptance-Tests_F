# language: es
@HUN07 @no_funcional @integridad
Característica: HUN07 Integridad del historial de entregas
  Como ciudadano que genera RAEE en su hogar
  Quiero que el historial de mi entrega no pueda alterarse
  Para confiar en las pruebas de su destino

  @positivo
  Escenario: Registro completo de cada cambio de estado
    Dado que un gestor cambia una entrega de la etapa "Recolección" a "Centro de Acopio"
    Cuando el sistema registra el cambio
    Entonces el registro contiene los siguientes datos:
      | dato    |
      | usuario |
      | fecha   |
      | hora    |
    Y el sistema guarda esos datos en el 100 % de los cambios de estado
    Y el registro queda bloqueado para edición y eliminación

  @negativo
  Esquema del escenario: Intento de alteración del historial
    Dado que existe un cambio de estado registrado
    Cuando un usuario con perfil "<perfil>" intenta "<acción>" el registro
    Entonces el sistema rechaza la acción
    Y el intento queda guardado en el registro de auditoría

    Ejemplos:
      | perfil        | acción  |
      | ciudadano     | editar  |
      | gestor        | borrar  |
      | administrador | editar  |
      | administrador | borrar  |
