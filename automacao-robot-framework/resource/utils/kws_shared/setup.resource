*** Settings ***
Resource    ../../common/variables.resource
Resource    ../../common/libraries.resource

*** Keywords ***
Abrir o navegador
    [Documentation]    Abre o navegador
    [Arguments]    ${BROWSER}
    Open Browser    about:blank    ${BROWSER}
    Maximize Browser Window

    Capture Page Screenshot

Ir para a url
    [Documentation]    Acessa a url informada
    [Arguments]    ${URL}
    Go To    ${URL}
    Maximize Browser Window

    Capture Page Screenshot

Abrir o navegador e acessar a url
    [Documentation]    Abre o navegador e acessa a url informada
    [Arguments]    ${BROWSER}    ${URL}
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Capture Page Screenshot
