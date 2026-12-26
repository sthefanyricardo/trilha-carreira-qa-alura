*** Settings ***
Resource    ../common/variables.resource
Resource    ../common/libraries.resource
Resource    ../common/keywords.resource

Variables   ../utils/variables/variaveis_primeiro_teste.resource


*** Variables ***
${URL}    http://localhost:3000
${BROWSER}    Chrome

${NOME_COLABORADOR}    Akemi
${CARGO_COLABORADOR}    Desenvolvedora
${IMAGEM_COLABORADOR}    https://picsum.photos/200/300

${MSG_TELA_INICIAL}    Preencha os dados para criar o card do colaborador

*** Keywords ***
Abrir a aplicação Organo no navegador
    [Documentation]    Abre a aplicação no navegador
    Abrir o navegador    ${BROWSER}

    Ir para a url    ${URL}

Verificar se a aplicação Organo foi carregada corretamente
    [Documentation]    Verifica se a aplicação Organo foi carregada corretamente

    Validar que a página contém o texto    ${MSG_TELA_INICIAL}


Preencher os campos do formulário na página inicial da aplicação Organo
    [Documentation]    Preenche os campos do formulário na aplicação Organo
    
    Verificar se a aplicação Organo foi carregada corretamente

    Validar que o elemento está visível na página    id:form-nome

    Input Text    id:form-nome      ${NOME_COLABORADOR}
    Input Text    id:form-cargo     ${CARGO_COLABORADOR}
    Input Text    id:form-imagem    ${IMAGEM_COLABORADOR}

    Click Element    class:lista-suspensa

    Click Element    //option[contains(.,'Programação')]

