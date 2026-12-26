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

Dado que eu esteja na aplicação Organo e não preencho os campos do formulário
    [Documentation]    Mantém os campos obrigatórios vazios para testar as validações
    Dado que eu esteja na aplicação Organo posso verificar se a aplicação Organo foi carregada corretamente

Dado que eu esteja na aplicação Organo e preencha somente os campos obrigatórios do formulario
    [Documentation]    Preenche os campos obrigatórios e deixa a imagem vazia
    Dado que eu esteja na aplicação Organo posso verificar se a aplicação Organo foi carregada corretamente
    Validar que o elemento está visível na página    ${CAMPO_NOME}
    Input Text    ${CAMPO_NOME}      ${NOME_COLABORADOR}
    Input Text    ${CAMPO_CARGO}     ${CARGO_COLABORADOR}
    Click Element    ${CAMPO_TIME}
    Click Element    ${PROGRAMACAO}

Dado que eu preencha os campos obrigatórios exceto o nome
    Dado que eu esteja na aplicação Organo posso verificar se a aplicação Organo foi carregada corretamente
    Input Text    ${CAMPO_CARGO}     ${CARGO_COLABORADOR}
    Input Text    ${CAMPO_IMAGEM}    ${IMAGEM_COLABORADOR}
    Click Element    ${CAMPO_TIME}
    Click Element    ${PROGRAMACAO}

Dado que eu preencha os campos obrigatórios exceto o cargo
    Dado que eu esteja na aplicação Organo posso verificar se a aplicação Organo foi carregada corretamente
    Input Text    ${CAMPO_NOME}      ${NOME_COLABORADOR}
    Input Text    ${CAMPO_IMAGEM}    ${IMAGEM_COLABORADOR}
    Click Element    ${CAMPO_TIME}
    Click Element    ${PROGRAMACAO}

Dado que eu preencha os campos obrigatórios exceto o time
    Dado que eu esteja na aplicação Organo posso verificar se a aplicação Organo foi carregada corretamente
    Input Text    ${CAMPO_NOME}      ${NOME_COLABORADOR}
    Input Text    ${CAMPO_CARGO}     ${CARGO_COLABORADOR}
    Input Text    ${CAMPO_IMAGEM}    ${IMAGEM_COLABORADOR}

Dado que eu preencha o nome com apenas espaços
    Dado que eu esteja na aplicação Organo posso verificar se a aplicação Organo foi carregada corretamente
    Input Text    ${CAMPO_NOME}      ${SPACE}
    Input Text    ${CAMPO_CARGO}     ${CARGO_COLABORADOR}
    Input Text    ${CAMPO_IMAGEM}    ${IMAGEM_COLABORADOR}
    Click Element    ${CAMPO_TIME}
    Click Element    ${PROGRAMACAO}

Dado que eu preencha o cargo com apenas espaços
    Dado que eu esteja na aplicação Organo posso verificar se a aplicação Organo foi carregada corretamente
    Input Text    ${CAMPO_NOME}      ${NOME_COLABORADOR}
    Input Text    ${CAMPO_CARGO}     ${SPACE}
    Input Text    ${CAMPO_IMAGEM}    ${IMAGEM_COLABORADOR}
    Click Element    ${CAMPO_TIME}
    Click Element    ${PROGRAMACAO}

Então uma mensagem de erro será exibida informando quais são os campos obrigatórios
    Então o campo nome deve exibir a mensagem de erro
    Então o campo cargo deve exibir a mensagem de erro
    Então o campo time deve exibir a mensagem de erro

Então o campo nome deve exibir a mensagem de erro
    Validar mensagem de erro de campo obrigatório    ${ERRO_CAMPO_NOME}    ${MSG_ERRO_NOME}

Então o campo cargo deve exibir a mensagem de erro
    Validar mensagem de erro de campo obrigatório    ${ERRO_CAMPO_CARGO}    ${MSG_ERRO_CARGO}

Então o campo time deve exibir a mensagem de erro
    Validar mensagem de erro de campo obrigatório    ${ERRO_CAMPO_TIME}    ${MSG_ERRO_TIME}

Validar mensagem de erro de campo obrigatório
    [Arguments]    ${LOCATOR}    ${MENSAGEM}
    Validar que o elemento está visível na página    ${LOCATOR}
    Element Text Should Be    ${LOCATOR}    ${MENSAGEM}
