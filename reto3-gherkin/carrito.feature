# Este archivo prueba las funciones principales del carrito de compras de Amazon.
# Asumimos que el usuario ya inició sesión y tiene una cuenta activa.

Feature: Gestión del carrito de compras en Amazon

  Background:
    Given que el usuario tiene la sesión iniciada en la aplicación
    And su carrito de compras está vacío inicialmente

  @humo @critico
  Scenario: Añadir un producto nuevo al carrito
    When el usuario busca "Kindle Paperwhite" en la tienda
    And hace clic en el botón "Agregar al carrito"
    Then el sistema muestra una confirmación visual de "Agregado"
    And el contador del carrito en la parte superior cambia a 1

  @regresion
  Scenario: Eliminar un producto que ya estaba en el carrito
    Given que el usuario tiene 1 "Funda para Kindle" guardada en su carrito
    When el usuario entra a la pantalla del carrito
    And hace clic en la opción "Eliminar" debajo del producto
    Then el producto desaparece visualmente de la lista
    And el sistema muestra el texto "Tu carrito de Amazon está vacío"

  @regresion @calculos
  Scenario Outline: Calcular el total a pagar dependiendo la cantidad de artículos
    When el usuario agrega <cantidad> unidades del producto "<producto>" que cuesta $<precio_unitario>
    Then el subtotal mostrado en el carrito debe ser de $<total_esperado>

    Examples:
      | cantidad | producto         | precio_unitario | total_esperado |
      | 1        | Audífonos Sony   | 1000            | 1000           |
      | 2        | Cables USB-C     | 150             | 300            |
      | 5        | Libros de texto  | 200             | 1000           |
      | 0        | Mouse Gamer      | 500             | 0              |