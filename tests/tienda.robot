*** Settings ***

Library    SeleniumLibrary

Resource    ../resources/variables.robot
Resource    ../resources/locators.robot
Resource    ../resources/keywords.robot

Suite Setup       Abrir Aplicacion
Suite Teardown    Cerrar Aplicacion

Test Teardown     Capture Page Screenshot


*** Test Cases ***

TC001 Validar carga de pagina

    Element Should Be Visible    ${BTN_LOGIN}

    Element Should Be Visible    ${TXT_DEPARTURE}

    Element Should Be Visible    ${TXT_RETURN}

    Element Should Be Visible    ${TXT_ADULTS}

    Element Should Be Visible    ${TXT_CHILDREN}

    Element Should Be Visible    ${BTN_SEARCH}


TC002 Validar formulario

    Element Should Be Visible    ${TXT_DEPARTURE}

    Element Should Be Visible    ${TXT_RETURN}

    Element Should Be Visible    ${TXT_ADULTS}

    Element Should Be Visible    ${TXT_CHILDREN}

    Element Should Be Visible    ${BTN_SEARCH}


TC003 Login correcto

    Click Element    ${BTN_LOGIN}

    Wait Until Element Is Visible    ${TXT_USERNAME}

    Click Element    ${TXT_USERNAME}
    Input Text    ${TXT_USERNAME}    estudiante

    Click Element    ${TXT_PASSWORD}
    Input Password    ${TXT_PASSWORD}    automatizacion123

    Capture Page Screenshot

    Click Element    ${BTN_SIGNIN}

    Sleep    3s

    Capture Page Screenshot

TC004 Validar saludo

    Element Should Be Visible    ${LBL_HELLO}


TC005 Validar usuario autenticado

    Element Should Be Visible    ${LBL_HELLO}

TC006 Seleccionar fecha de salida

    Seleccionar Fecha Salida

    ${fecha}=    Get Value    ${TXT_DEPARTURE}

    Should Not Be Empty    ${fecha}

TC007 Seleccionar fecha de regreso

    Seleccionar Fecha Salida
    Seleccionar Fecha Regreso

    ${salida}=    Get Value    ${TXT_DEPARTURE}
    ${regreso}=    Get Value    ${TXT_RETURN}

    Should Not Be Empty    ${salida}
    Should Not Be Empty    ${regreso}

TC008 Validar rango incorrecto

    Click Element    ${TXT_RETURN}

    Capture Page Screenshot

    Page Should Contain Element    ${TXT_RETURN}

TC009 Cambiar cantidad de adultos

    Seleccionar Cantidad Adultos    2

    ${adultos}=    Get Element Attribute    ${TXT_ADULTS}    value

    Should Contain    ${adultos}    2

TC010 Seleccionar tres adultos

    Seleccionar Cantidad Adultos    3

    ${adultos}=    Get Element Attribute    ${TXT_ADULTS}    value

    Should Be Equal    ${adultos}    3

TC011 Buscar viajes

    Seleccionar Fecha Salida

    Seleccionar Fecha Regreso

    Seleccionar Cantidad Adultos    2

    Click Element    ${BTN_SEARCH}

    Wait Until Element Is Visible    ${LBL_DESTINO}    15s

    Element Should Be Visible    ${LBL_DESTINO}