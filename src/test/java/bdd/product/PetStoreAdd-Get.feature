@Pruebas-ADD-GET
Feature: Certificar API "https://petstore.swagger.io/"

  Background:
    * url urlBase
    * def body =  read ('classpath:resources/json/auth/bodyAdd1.json')
    * header Accept = "application/json"
    * header 'Content-Type' = "application/json"


  Scenario Outline: Añadir una mascota a la tienda - <CasoPrueba>
    Given path  '/v2/pet'
    And  request body
    When method post
    Then status 200
    And match response.name == "doggie"
    And match response.status == "available"
    Examples:
      |read('classpath:resources/csv/auth/datadriveadd1.csv')|


  Scenario Outline:  Consultar la mascota ingresada previamente (Búsqueda por id ) -<CasoPrueba>
    Given path '/v2/pet/<id>'
    When method get
    Then status 200
    And match response.name == "doggie"
    Examples:
      |read('classpath:resources/csv/auth/datadriveadd1.csv')|
