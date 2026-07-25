*** Settings ***

Library    SeleniumLibrary
Library    RPA.Excel.Files

Resource    variables.robot
Resource    locators.robot

*** Keywords ***

Abrir Aplicacion

    Open Browser    ${URL}    ${BROWSER}

    Maximize Browser Window

    Wait Until Element Is Visible    ${BTN_LOGIN}    ${TIMEOUT}


Cerrar Aplicacion

    Capture Page Screenshot

    Close Browser


Leer Datos

    Open Workbook    ${EXCEL}

    Set Active Worksheet    ${SHEET}

    ${datos}=    Read Worksheet As Table    header=True

    Close Workbook

    RETURN    ${datos}


Obtener Datos Del Escenario

    [Arguments]    ${escenario}

    ${datos}=    Leer Datos

    FOR    ${fila}    IN    @{datos}

        Log To Console    ${fila}

        IF    '${fila}[Escenario]' == '${escenario}'
            RETURN    ${fila}
        END

    END

    Fail    No existe el escenario ${escenario}}


Iniciar Sesion
    [Arguments]    ${usuario}    ${password}

    Wait Until Element Is Visible    ${BTN_LOGIN}    10s
    Click Element    ${BTN_LOGIN}

    Wait Until Element Is Visible    ${TXT_USERNAME}    10s

    Click Element    ${TXT_USERNAME}
    Press Keys       ${TXT_USERNAME}    CTRL+A
    Press Keys       ${TXT_USERNAME}    BACKSPACE
    Input Text       ${TXT_USERNAME}    ${usuario}

    Click Element    ${TXT_PASSWORD}
    Press Keys       ${TXT_PASSWORD}    CTRL+A
    Press Keys       ${TXT_PASSWORD}    BACKSPACE
    Input Password   ${TXT_PASSWORD}    ${password}

    Click Element    ${BTN_SIGNIN}

    Wait Until Element Is Visible    ${LBL_HELLO}    15s
Validar Login

    Element Should Be Visible    ${LBL_HELLO}

Seleccionar Fecha Salida

    Click Element    ${TXT_DEPARTURE}
    Wait Until Element Is Visible    ${DAY_DEPARTURE}    10s
    Click Element    ${DAY_DEPARTURE}

Seleccionar Fecha Regreso

    Click Element    ${TXT_RETURN}
    Wait Until Element IsVisible    ${DAY_RETURN}    10s
    Click Element    ${DAY_RETURN}

Seleccionar Cantidad Adultos
    [Arguments]    ${cantidad}

    Click Element    ${TXT_ADULTS}

    Wait Until Element Is Visible    xpath=//li[normalize-space()='${cantidad}']

    Click Element    xpath=//li[normalize-space()='${cantidad}']

    Press Keys    NONE    ESC