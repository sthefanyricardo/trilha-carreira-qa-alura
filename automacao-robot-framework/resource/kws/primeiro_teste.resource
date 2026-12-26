*** Settings ***
Resource    ../common/variables.resource
Resource    ../common/libraries.resource
Resource    ../common/keywords.resource

*** Variables ***
${URL}        http://localhost:3000
${BROWSER}    Chrome

*** Keywords ***
Abrir a aplicação no navegador
    [Arguments]    ${BROWSER}
    Abrir o navegador    ${BROWSER}

    Ir para a url    ${URL}

    Wait Until Page Contains    Preencha os dados para criar o card do colaborador    timeout=10s


Preencher os campos do formulário
    [Documentation]    Preenche os campos do formulário
    Open Browser    ${URL}    ${BROWSER}

    Wait Until Element Is Visible    id:form-nome    timeout=10s

    Input Text    id:form-nome      Akemi
    Input Text    id:form-cargo     Desenvolvedora
    Input Text    id:form-imagem    https://picsum.photos/200/300
    Click Element    class:lista-suspensa
    Click Element    //option[contains(.,'Programação')]

