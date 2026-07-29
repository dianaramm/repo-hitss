Feature: Funcionalidad de búsqueda de productos en Amazon

  Scenario: Búsqueda exitosa que retorna resultados
    Given que el usuario está en la página principal de Amazon
    And la barra de búsqueda superior está habilitada
    When el usuario escribe "Huawei Metapad T10" en la barra de búsqueda
    And hace clic en el botón con forma de lupa
    Then el sistema muestra el catálogo de resultados
    And aparece el producto buscado en la primera página

  Scenario: Búsqueda de un producto sin resultados
    Given que el usuario está en la página principal de Amazon
    When el usuario escribe una serie de caracteres inválidos como "xyz987qwerty"
    And hace clic en el botón con forma de lupa
    Then el sistema muestra el mensaje "No hay resultados para xyz987qwerty"
