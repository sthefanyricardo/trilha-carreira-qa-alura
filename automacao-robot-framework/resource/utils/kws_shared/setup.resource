*** Settings ***
Resource    ../../common/variables.resource
Resource    ../../common/libraries.resource

*** Keywords ***
Abrir o navegador
    [Documentation]    Abre o navegador
    [Arguments]    ${BROWSER}
    Open Browser    ${BROWSER}

Ir para a url
    [Documentation]    Acessa a url informada
    [Arguments]    ${URL}
    Go To    ${URL}

Preencher os campos do formulário
    [Documentation]    Preenche os campos do formulário
    Open Browser    ${URL}    ${BROWSER}

    Wait Until Element Is Visible    id:form-nome    timeout=10s

    Input Text    id:form-nome      Akemi
    Input Text    id:form-cargo     Desenvolvedora
    Input Text    id:form-imagem    https://picsum.photos/200/300
    Click Element    class:lista-suspensa
    Click Element    //option[contains(.,'Programação')]

