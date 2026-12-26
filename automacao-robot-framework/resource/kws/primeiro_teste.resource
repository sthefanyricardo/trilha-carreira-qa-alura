*** Settings ***
Resource    ../common/variables.resource
Resource    ../common/libraries.resource
Resource    ../common/keywords.resource
Resource    ../utils/variables/variaveis_primeiro_teste.resource
Resource    ../page_objects/organo_main.resource

*** Keywords ***
Abrir a aplicação Organo no navegador
    [Documentation]    Abre a aplicação no navegador
    Abrir o navegador e acessar a url    ${BROWSER}    ${URL}


Dado que eu esteja na aplicação Organo posso verificar se a aplicação Organo foi carregada corretamente
    [Documentation]    Verifica se a aplicação Organo foi carregada corretamente

    Validar que a página contém o texto    ${MSG_TELA_INICIAL}


Dado que eu esteja na aplicação Organo e preencha os campos do formulário
    [Documentation]    Preenche os campos do formulário na aplicação Organo
    
    Dado que eu esteja na aplicação Organo posso verificar se a aplicação Organo foi carregada corretamente

    Validar que o elemento está visível na página    ${CAMPO_NOME}

    Input Text    ${CAMPO_NOME}      ${NOME_COLABORADOR}
    Input Text    ${CAMPO_CARGO}     ${CARGO_COLABORADOR}
    Input Text    ${CAMPO_IMAGEM}    ${IMAGEM_COLABORADOR}

    Click Element    ${CAMPO_TIME}
    Click Element    ${PROGRAMACAO}

Quando realizar o clique no botão "Criar Card"
    Click Element    ${CAMPO_CARD}

Então um card será criado no time esperado
    Element Should Be Visible    ${CARD_COLABORADOR}

