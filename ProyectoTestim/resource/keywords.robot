*** Settings ***
Library           SeleniumLibrary
Resource          ../variables/variables.robot

* Keywords *
Abrir aplicacion
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    0.3 seconds
    Wait Until Element Is Visible    xpath=//button[contains(text(), "Log in")]    10s

Cerrar aplicacion
    Close Browser

Iniciar sesion
    [Arguments]    ${user}    ${pass}
    Wait Until Element Is Visible    xpath=//button[contains(text(), "Log in")]    10s
    Click Button                     xpath=//button[contains(text(), "Log in")]
    
    Wait Until Element Is Visible    xpath=//form[@id="login"]//input[@type="text"]    10s
    Click Element                    xpath=//form[@id="login"]//input[@type="text"]
    Press Keys                       None    CTRL+A+BACKSPACE
    Press Keys                       None    ${user}
    
    Click Element                    xpath=//form[@id="login"]//input[@type="password"]
    Press Keys                       None    CTRL+A+BACKSPACE
    Press Keys                       None    ${pass}
    Press Keys                       xpath=//form[@id="login"]//input[@type="password"]    ENTER

Seleccionar fecha de salida
    [Arguments]    ${fecha}
    Wait Until Element Is Visible    xpath=(//input)[1]    10s
    Click Element                    xpath=(//input)[1]
    Press Keys                       None    CTRL+A+BACKSPACE
    Press Keys                       None    ${fecha}
    Press Keys                       None    ENTER
    Sleep                            0.5 seconds

Seleccionar fecha de regreso
    [Arguments]    ${fecha}
    Wait Until Element Is Visible    xpath=(//input)[2]    10s
    Click Element                    xpath=(//input)[2]
    Press Keys                       None    CTRL+A+BACKSPACE
    Press Keys                       None    ${fecha}
    Press Keys                       None    ENTER
    Sleep                            0.5 seconds