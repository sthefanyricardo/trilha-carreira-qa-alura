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


Preencher os campos do formulário na página inicial da aplicação Organo
    [Documentation]    Preenche os campos do formulário na aplicação Organo
    
    Validar que o elemento está visível na página    id:form-nome

    Input Text    id:form-nome      Akemi
    Input Text    id:form-cargo     Desenvolvedora
    Input Text    id:form-imagem    https://picsum.photos/200/300

    Click Element    class:lista-suspensa

    Click Element    //option[contains(.,'Programação')]

