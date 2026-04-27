Feature: Practica 2

  @regresion
  Scenario: Caso 2 - Logueo de usuario con variables
    Given url "https://petstore.swagger.io/v2"
    And path "user/login"
    And param username = "carlosqateam"
    And param password = "12345678"
    When method get
    Then status 200
    * print response
    And match response.code == 200

  Scenario: Caso 1 - Crear Usuario PetStore
    * def body =
      """
      {
        "id": 2,
        "username": "nombre1",
        "firstName": "Andree",
        "lastName": "Acosta",
        "email": "juniorandree123@gmail.com",
        "password": "1234567",
        "phone": "987654321",
        "userStatus": 1
      }
      """
    Given url "https://petstore.swagger.io/v2"
    And path "user"
    And request body
    When method post
    Then status 200


  Scenario: Ejercicio assert
    * def nombre = 'andree '
    * def numero = 10
    * def respuesta = nombre + numero
    * print respuesta
    Then assert nombre + numero == 'andree 10'


  Scenario: Mostrar informacion del usuario
    * def username = 'nombre2'
    Given url "https://petstore.swagger.io/v2"
    And path "user/" + username
    When method get
    Then status 200
    * print response
    And match response.username == username
    And match response contains { id:3 }

@unico1
Scenario Outline: Crear Usuario de forma multiple
  * def body =
    """
    {
    "id": 2,
    "username": "<username>",
    "firstName": "<username2>",
    "lastName": "<apellido>",
    "email": "<correo>",
    "password": "<password>",
    "phone": "<cell>",
    "userStatus": 1
    }
    """
  Given url "https://petstore.swagger.io/v2"
  And path "user"
  And request body
  When method post
  Then status 200

  Examples:
    | username  | username2 | apellido | correo                     | password  | cell       |
    | nombre1   | Andree    | Acosta   | juniorandree123@gmail.com  | 123445    | 987654321 |
    | nombre2   | Andree    | Acosta   | juniorandree123@gmail.com  | 123456    | 987654322 |
    | nombre3   | Andree    | Acosta   | juniorandree123@gmail.com  | 1234567   | 987654323 |


  # Video 3 - 1:02:10