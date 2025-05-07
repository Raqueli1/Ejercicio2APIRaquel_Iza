# Proyecto de Automatización de APIs -RI

Esta prueba técnica tiene como objetivo es demostrar habilidades de automatización de pruebas sobre servicios REST utilizando **Karate Framework**.

Tecnologías Utilizadas
- Maven 3.9.9
- Java 21
- Karate Framework
- Formato de datos: Boby JSON / Data CSV
- API Swagger PetStore  (https://petstore.swagger.io/)

Descripción automatización API Swagger PetStore
Casos de Prueba:
1. Agregar una mascota
2. Consultar la mascota creada
3. Actualizar la mascota creada
4. Consultar mascotas por estado "sold"

Los casos de prueba están estructurados en escenarios utilizando el lenguaje Gherkin, haciendo uso de Karate para validaciones, parametrización de datos y manejo de peticiones HTTP.

Para ejecutar los casos ejecutar el comando: mvn test
Consola: Maven mostrará los resultados directamente.
Archivos HTML/JSON (Karate): se pueden encontrar en target/karate-reports (si usas Karate con karate-maven-plugin).

PetStoreAdd-Get.feature -- Añadir una mascota a la tienda y Consultar la mascota ingresada previamente (Búsqueda por ID)
PetStorePut-Get.feature --Actualizar el nombre de la mascota y el estatus de la mascota a “sold” Consultar la mascota modificada por estatus (Búsqueda por estatus)


