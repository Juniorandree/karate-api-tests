Feature: Practica 1
  @regression @create
  Scenario: Caso 1 - Crear Usuario PetStore
  Given url "https://petstore.swagger.io/v2"
    And path "user"
    And request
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
    When method post
    Then status 200

    @login
    Scenario: Caso 2 - Logueo de usuario PetStore
    Given url "https://petstore.swagger.io/v2"
      And path "user/login"
      And param username = "carlosqateam"
      And param password = "12345678"
      When method get
      Then status 200

  @regression
  Scenario Outline: Caso 3 - Crear Usuario PetStore
    Given url "https://petstore.swagger.io/v2"
    And path "user"
    And request
      """
      {
        "id": <id>,
        "username": "<username>",
        "firstName": "Andree",
        "lastName": "Acosta",
        "email": "juniorandree123@gmail.com",
        "password": "<password>",
        "phone": "987654321",
        "userStatus": 1
      }
      """
    When method post
    Then status 200

    Examples:
      | id | username  | password  |
      | 2  | nombre1   | 123445    |
      | 3  | nombre2   | 123456    |
      | 4  | nombre3   | 1234567   |





