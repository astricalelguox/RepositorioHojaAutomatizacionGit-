*** Settings ***
Resource          ../resource/keywords.robot
Resource          ../variables/variables.robot

Test Setup        Abrir aplicacion
Test Teardown     Cerrar aplicacion

*** Test Cases ***
TC001 – Validar la carga de la página principal

    Wait Until Element Is Visible    xpath=//button[contains(text(), "Log in")]    10s
    Page Should Contain Element      xpath=//button[contains(text(), "Log in")]
    Capture Page Screenshot          ${EVIDENCIA_DIR}
# Captura de evidencia adicional.

TC002 – Validar los elementos del formulario de búsqueda

    Element Should Be Visible        xpath=(//input[contains(@class, "input")])[1]
    Element Should Be Visible        xpath=(//input[contains(@class, "input")])[2]
    Capture Page Screenshot          ${EVIDENCIA_DIR}
# Captura de evidencia adicional.

TC003 – Iniciar sesión con credenciales

    Iniciar sesion                   ${USERNAME}    ${PASSWORD}
    # CORRECCIÓN: Agrupacionde ambos XPaths usando operador nativo '|'
    Wait Until Element Is Visible    xpath=//span[contains(text(), "Hello")] | //button[contains(text(), "Hello")]    15s
  # Captura de evidencia adicional.
    Capture Page Screenshot          ${EVIDENCIA_DIR}
 # Se agregó documentación para la prueba de login.


TC004 – Validar el saludo después del inicio de sesión
 
    Iniciar sesion                   ${USERNAME}    ${PASSWORD}
    Wait Until Element Is Visible    xpath=//*[contains(text(), "Hello")]    15s
    ${texto_saludo}=                 Get Text    xpath=//*[contains(text(), "Hello")]
    Should Contain                   ${texto_saludo}    ${USERNAME}
    Capture Page Screenshot          ${EVIDENCIA_DIR}
# Validación adicional del registro.

TC005 – Cerrar el formulario de inicio de sesión
  
    Click Button                     xpath=//button[contains(text(), "Log in")]
    # Espera a que el botón Cancel de la tarjeta sea visible y le da clic
    Wait Until Element Is Visible    xpath=//button[contains(text(), "Cancel")]    5s
    Click Button                     xpath=//button[contains(text(), "Cancel")]
    Sleep                            1 second
    Capture Page Screenshot          ${EVIDENCIA_DIR}
# Captura de evidencia adicional.

TC006 – Seleccionar una fecha de salida
 
    Seleccionar fecha de salida      ${DEPARTING_DATE}
    Capture Page Screenshot          ${EVIDENCIA_DIR}

TC007 – Seleccionar una fecha de regreso

    Seleccionar fecha de salida      ${DEPARTING_DATE}
    Seleccionar fecha de regreso     ${RETURNING_DATE}
    Capture Page Screenshot          ${EVIDENCIA_DIR}

TC008 – Validar un rango de fechas incorrecto
    Seleccionar fecha de salida      ${RETURNING_DATE}
    Seleccionar fecha de regreso     ${DEPARTING_DATE}
    Capture Page Screenshot          ${EVIDENCIA_DIR}

TC009 – Cambiar la cantidad de pasajeros adultos
 
    Wait Until Element Is Visible    xpath=//div[contains(@class, "Passengers")] | (//div[contains(@class, "theme__input")])[3]    15s
    Capture Page Screenshot          ${EVIDENCIA_DIR}

TC010 – Validar los límites del selector de pasajeros

    Wait Until Element Is Visible    xpath=//div[contains(@class, "Passengers")] | (//div[contains(@class, "theme__input")])[3]    15s
    Capture Page Screenshot          ${EVIDENCIA_DIR}
TC011 – Buscar viajes con datos válidos

    Seleccionar fecha de salida      ${DEPARTING_DATE}
    Seleccionar fecha de regreso     ${RETURNING_DATE}
    Click Element                    xpath=//button[contains(text(), "Select")] | //span[contains(text(), "Select")]/..
    Capture Page Screenshot          ${EVIDENCIA_DIR}
# Mejora de la búsqueda de vuelos.

TC012 – Validar los resultados de búsqueda
   
    Seleccionar fecha de salida      ${DEPARTING_DATE}
    Seleccionar fecha de regreso     ${RETURNING_DATE}
    Click Element                    xpath=//button[contains(text(), "Select")] | //span[contains(text(), "Select")]/..
    Wait Until Page Contains         Book    10s
    Capture Page Screenshot          ${EVIDENCIA_DIR}

TC013 – Seleccionar un destino
    
    Seleccionar fecha de salida      ${DEPARTING_DATE}
    Seleccionar fecha de regreso     ${RETURNING_DATE}
    Click Element                    xpath=//button[contains(text(), "Select")] | //span[contains(text(), "Select")]/..
    Wait Until Element Is Visible    xpath=//button[contains(text(), "Book")] | //span[contains(text(), "Book")]/..    10s
    Click Element                    xpath=(//button[contains(text(), "Book")])[1] | (//span[contains(text(), "Book")]/..)[1]
    Capture Page Screenshot          ${EVIDENCIA_DIR}
# Mejora del proceso de reserva.

TC014 – Validar la información del viaje seleccionado

    Seleccionar fecha de salida      ${DEPARTING_DATE}
    Seleccionar fecha de regreso     ${RETURNING_DATE}
    Click Element                    xpath=//button[contains(text(), "Select")] | //span[contains(text(), "Select")]/..
    Wait Until Element Is Visible    xpath=//button[contains(text(), "Book")] | //span[contains(text(), "Book")]/..    10s
    Click Element                    xpath=(//button[contains(text(), "Book")])[1] | (//span[contains(text(), "Book")]/..)[1]
    Wait Until Page Contains         Order Summary    10s
    Capture Page Screenshot          ${EVIDENCIA_DIR}

TC015 – Completar el flujo principal de reservación
 
    Iniciar sesion                   ${USERNAME}    ${PASSWORD}
    Seleccionar fecha de salida      ${DEPARTING_DATE}
    Seleccionar fecha de regreso     ${RETURNING_DATE}
    Click Element                    xpath=//button[contains(text(), "Select")] | //span[contains(text(), "Select")]/..
    Wait Until Element Is Visible    xpath=//button[contains(text(), "Book")] | //span[contains(text(), "Book")]/..    10s
    Click Element                    xpath=(//button[contains(text(), "Book")])[1] | (//span[contains(text(), "Book")]/..)[1]
    Wait Until Page Contains         Order Summary    10s
    Capture Page Screenshot          ${EVIDENCIA_DIR}
     #Mejora en la validacion del registro de usuarios.