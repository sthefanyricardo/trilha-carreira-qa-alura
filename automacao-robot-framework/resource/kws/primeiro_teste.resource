*** Settings ***
Resource    ../common/variables.resource
Resource    ../common/libraries.resource
Resource    ../common/keywords.resource

*** Variables ***
${URL}    http://localhost:3000    

${BROWSER}    Chrome

*** Keywords ***
Abrir a aplicação Organo no navegador
    [Documentation]    Abre a aplicação no navegador
    Abrir o navegador    ${BROWSER}

    Ir para a url    ${URL}

Verificar se a aplicação Organo foi carregada corretamente
    [Documentation]    Verifica se a aplicação Organo foi carregada corretamente

    Validar que a página contém o texto    Preencha os dados para criar o card do colaborador


Preencher os campos do formulário
    [Documentation]    Preenche os campos do formulário na aplicação

    Abrir a aplicação Organo no navegador

    Wait Until Element Is Visible    id:form-nome    timeout=10s

    Input Text    id:form-nome      Akemi
    Input Text    id:form-cargo     Desenvolvedora
    Input Text    id:form-imagem    https://picsum.photos/200/300
    Click Element    class:lista-suspensa
    Click Element    //option[contains(.,'Programação')]

