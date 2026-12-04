# language: es
@HUN02 @no_funcional @seguridad
Característica: HUN02 Protección de datos personales
  Como usuario registrado de RAEE Track
  Quiero que mis datos personales estén protegidos y se usen solo con mi consentimiento
  Para sentirme seguro de usar la aplicación

  @verificable
  Escenario: Transmisión y almacenamiento seguro de los datos
    Dado que un usuario de prueba registra sus datos personales en la aplicación
    Cuando el sistema transmite y almacena los datos
    Entonces se verifica lo siguiente:
      | verificación                          | resultado esperado           |
      | tráfico transmitido por HTTPS con TLS | 100 %, TLS 1.2 o superior    |
      | datos personales en la base de datos  | cifrados con AES-256         |
      | contraseña almacenada                 | hash con sal, no texto plano |

  @positivo
  Escenario: Registro del consentimiento
    Dado que el usuario se encuentra en el proceso de registro
    Cuando acepta el tratamiento de sus datos personales
    Entonces el sistema registra el consentimiento con los siguientes datos:
      | dato                  |
      | consentimiento        |
      | fecha                 |
      | hora                  |

  @negativo
  Escenario: Uso de datos sin consentimiento
    Dado que el usuario no otorgó su consentimiento para el tratamiento de sus datos
    Cuando el sistema intenta iniciar un tratamiento que requiere consentimiento
    Entonces el sistema impide el procesamiento
    Y no utiliza los datos para esa finalidad
