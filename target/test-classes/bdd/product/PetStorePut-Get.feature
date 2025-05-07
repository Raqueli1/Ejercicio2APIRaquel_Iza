@Pruebas-ADD-GET
Feature: Certificar API "https://petstore.swagger.io/"

  Background:
    * url urlBase
    * def body =  read ('classpath:resources/json/auth/bodyAdd2.json')
    * header Accept = "application/json"
    * header 'Content-Type' = "application/json"


  Scenario Outline: Actualizar el nombre de la mascota y el estatus de la mascota a “sold”.- <CasoPrueba>
    Given path  '/v2/pet'
    And  request body
    When method put
    Then status 200
    Examples:
      |read('classpath:resources/csv/auth/datadriveadd2.csv')|


  Scenario Outline: Consultar la mascota modificada por estatus (Búsqueda por estatus)-<CasoPrueba>
    Given url 'https://petstore.swagger.io/v2/pet/findByStatus?status=sold'
    When method get
    Then status 200
    Examples:
      |read('classpath:resources/csv/auth/datadriveadd2.csv')|
    