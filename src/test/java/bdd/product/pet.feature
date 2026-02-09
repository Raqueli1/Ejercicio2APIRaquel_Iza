Feature: Flujo e2e servicio usuario en el end point 'https://petstore.swagger.io/

  Background:
    * url urlBase
    * def body = call read ('classpath:resources/json/auth/body_pet.json')
    * header Accept = "application/json"
    * header Content-Type = "application/json"
    * def tiempo_espera =
  """
     function(seconds){
         for(i=0; i<=seconds; i++){
            java.lang.Thread.sleep(4000);
          }
      }
   """


  Scenario Outline: T - Creacion de mascota en el endpoint 'https://petstore.swagger.io/
    Given path '/v2/pet'
    And request body
    When method POST
    * print response
    Then status 200
    Examples:
      |read('classpath:resources/csv/auth/datadriveadd1.csv')|

  Scenario: T - Certificar el servicio consulta con usuario antes creado
  #  * call tiempo_espera 4
    Given path '/v2/pet/7777'
    When method GET
    * print response
    And match response.name == "prueba"
    Then status 200


  Scenario Outline: T - Certificar el servicio update del usuario antes creado.
    Given path '/v2/pet/prueba'
    And request body
    When method PUT
  #  * configure connectTimeout = 150000
   # * configure readTimeout = 150000
    * print response
    Then status 200
    Examples:
      |read('classpath:resources/csv/auth/datadriveadd2.csv')|


  Scenario: T - Certificar el servicio DELETE del usuario antes ACTUALIZADO.
    Given path '/v2/pet/prueba1'
    When method DELETE
    * print response
    Then status 200

  Scenario: T - Certificar el servicio consulta del usuario antes eliminado.
    * call tiempo_espera 4
    Given path '/v2/pet/prueba1'
    When method GET
    * print response
    Then status 404