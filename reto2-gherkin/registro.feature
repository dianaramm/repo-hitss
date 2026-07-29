Feature: Registro de nuevos usuarios en Amazon

  Scenario: Registro exitoso con datos válidos
    Given que el usuario está en la página de registro de Amazon
    When el usuario ingresa su nombre y un correo electrónico válido
    And crea una contraseña de al menos 6 caracteres
    And hace clic en el botón de continuar
    Then el sistema crea la cuenta y redirige al inicio

  Scenario: Registro fallido por correo electrónico ya existente
    Given que el usuario está en la página de registro de Amazon
    When el usuario ingresa un correo que ya está asociado a otra cuenta
    And hace clic en el botón de continuar
    Then el sistema muestra una alerta indicando que el correo ya está en uso

  Scenario: Registro fallido por dejar los campos vacíos
    Given que el usuario está en la página de registro de Amazon
    When el usuario deja el campo de nombre o correo vacíos
    And hace clic en el botón de continuar
    Then el sistema muestra mensajes de error en los campos faltantes  
    