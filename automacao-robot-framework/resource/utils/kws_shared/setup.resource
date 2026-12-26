*** Settings ***
Resource    ../../common/variables.resource
Resource    ../../common/libraries.resource

*** Keywords ***
Abrir o navegador
    [Documentation]    Abre o navegador
    [Arguments]    ${BROWSER}
    Open Browser    about:blank    ${BROWSER}

Ir para a url
    [Documentation]    Acessa a url informada
    [Arguments]    ${URL}
    Go To    ${URL}

Abrir o navegador e acessar a url
    [Documentation]    Abre o navegador e acessa a url informada
    [Arguments]    ${BROWSER}    ${URL}
    Open Browser    ${URL}    ${BROWSER}
