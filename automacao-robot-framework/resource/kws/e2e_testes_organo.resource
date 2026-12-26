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


Dado que eu esteja na aplicação Organo e valido a página inicial
    [Documentation]    Verifica se a aplicação Organo foi carregada corretamente
    Validar que a página contém o texto    ${MSG_TELA_INICIAL}
    Capture Page Screenshot


Dado que eu esteja na aplicação Organo e preencha os campos do formulário
    [Documentation]    Preenche os campos do formulário na aplicação Organo
    Dado que eu esteja na aplicação Organo e valido a página inicial

    Preencher campos de texto do formulário    ${NOME_COLABORADOR}    ${CARGO_COLABORADOR}    ${IMAGEM_COLABORADOR}

    Selecionar o time "Programação" na lista de opções do formulário


Quando realizar o clique no botão "Criar Card"
    [Documentation]    Realiza o clique no botão "Criar Card" na aplicação Organo
    Click Element    ${CAMPO_CARD}


Então um card será criado na seção do time esperado
    [Documentation]    Verifica se o card foi criado na seção do time esperado
    Element Should Be Visible    ${CARD_COLABORADOR}
    Scroll Element Into View    ${CARD_COLABORADOR}
    Capture Page Screenshot


Dado que eu esteja na aplicação Organo e não preencho os campos do formulário
    [Documentation]    Mantém os campos obrigatórios vazios para testar as validações
    Dado que eu esteja na aplicação Organo e valido a página inicial


Dado que eu esteja na aplicação Organo e preencha somente os campos obrigatórios do formulario
    [Documentation]    Preenche os campos obrigatórios e deixa a imagem vazia
    Dado que eu esteja na aplicação Organo e valido a página inicial

    Preencher campos de texto do formulário    ${NOME_COLABORADOR}    ${CARGO_COLABORADOR}    ${EMPTY}

    Selecionar o time "Programação" na lista de opções do formulário


Dado que eu preencha os campos obrigatórios no formulário exceto o campo nome
    [Documentation]    Preenche os campos obrigatórios no formulário exceto o campo nome
    Dado que eu esteja na aplicação Organo e valido a página inicial

    Preencher campos de texto do formulário    ${EMPTY}    ${CARGO_COLABORADOR}    ${IMAGEM_COLABORADOR}

    Selecionar o time "Programação" na lista de opções do formulário


Dado que eu preencha os campos obrigatórios no formulário exceto o campo cargo
    [Documentation]    Preenche os campos obrigatórios no formulário exceto o campo cargo
    Dado que eu esteja na aplicação Organo e valido a página inicial

    Preencher campos de texto do formulário    ${NOME_COLABORADOR}    ${EMPTY}    ${IMAGEM_COLABORADOR}

    Selecionar o time "Programação" na lista de opções do formulário


Dado que eu preencha os campos obrigatórios no formulário e não selecione um time na lista de opções
    [Documentation]    Preenche os campos obrigatórios no formulário e não seleciona um time na lista de opções
    Dado que eu esteja na aplicação Organo e valido a página inicial

    Preencher campos de texto do formulário    ${NOME_COLABORADOR}    ${CARGO_COLABORADOR}    ${IMAGEM_COLABORADOR}


Preencher campos de texto do formulário
    [Documentation]    Preenche os campos de texto do formulário na aplicação Organo
    [Arguments]    ${NOME}    ${CARGO}    ${IMAGEM}
    Validar que o elemento está visível na página    ${CAMPO_NOME}

    Input Text    ${CAMPO_NOME}      ${NOME}
    Input Text    ${CAMPO_CARGO}     ${CARGO}
    Input Text    ${CAMPO_IMAGEM}    ${IMAGEM}


Selecionar o time "${time_especificado}" na lista de opções do formulário
    [Documentation]    Formata o locator do time e seleciona a opção no formulário
    Validar que o elemento está visível na página    ${CAMPO_TIME}

    ${LOCATOR_TIME}    Format String    ${OPCOES_SELECAO}    OPCOES=${time_especificado}

    Click Element    ${CAMPO_TIME}
    Click Element    ${LOCATOR_TIME}

Então uma mensagem de erro será exibida informando quais são os campos obrigatórios
    [Documentation]    Verifica se a mensagem de erro é exibida informando quais são os campos obrigatórios
    Então será exibida uma mensagem de erro no campo nome

    Então será exibida uma mensagem de erro no campo cargo

    Então será exibida uma mensagem de erro na lista de opções de time


Então será exibida uma mensagem de erro no campo nome
    [Documentation]    Verifica se a mensagem de erro é exibida no campo nome
    Validar mensagem de erro de campo obrigatório    ${ERRO_CAMPO_NOME}    ${MSG_ERRO_NOME}
    Scroll Element Into View    ${ERRO_CAMPO_NOME}
    Capture Page Screenshot


Então será exibida uma mensagem de erro no campo cargo
    [Documentation]    Verifica se a mensagem de erro é exibida no campo cargo
    Validar mensagem de erro de campo obrigatório    ${ERRO_CAMPO_CARGO}    ${MSG_ERRO_CARGO}
    Scroll Element Into View    ${ERRO_CAMPO_CARGO}
    Capture Page Screenshot


Então será exibida uma mensagem de erro na lista de opções de time
    [Documentation]    Verifica se a mensagem de erro é exibida na lista de opções de time
    Validar mensagem de erro de campo obrigatório    ${ERRO_CAMPO_TIME}    ${MSG_ERRO_TIME}
    Scroll Element Into View    ${ERRO_CAMPO_TIME}
    Capture Page Screenshot


Validar mensagem de erro de campo obrigatório
    [Documentation]    Valida se a mensagem de erro do campo obrigatório é exibida corretamente
    [Arguments]    ${LOCATOR}    ${MENSAGEM}
    Validar que o elemento está visível na página    ${LOCATOR}

    Element Text Should Be    ${LOCATOR}    ${MENSAGEM}


Quando criar "${quant_func}" cards no time "${time_especificado}"
    [Documentation]    Cria a quantidade de cards informada no time selecionado
    FOR    ${INDICE}    IN RANGE    ${quant_func}
        Preencher formulário com dados fictícios

        Selecionar o time "${time_especificado}" na lista de opções do formulário

        Quando realizar o clique no botão "Criar Card"
    END


Preencher formulário com dados fictícios
    [Documentation]    Gera nome, cargo e imagem fictícios com locale brasileiro
    ${NOME}    FakerLibrary.First Name
    ${CARGO}    FakerLibrary.Job
    ${IMAGEM}    FakerLibrary.Image Url    width=100    height=100

    Preencher campos de texto do formulário    ${NOME}    ${CARGO}    ${IMAGEM}


Então os "${quant_cards}" cards serão exibidos na seção do time "${time_especificado}"
    [Documentation]    Verifica a quantidade de cards na seção do time informado
    ${LOCATOR_CARDS}    Format String    ${LOCALIZADOR_CARDS}    time_especificado=${time_especificado}

    ${TOTAL_CARDS}    Get Element Count    ${LOCATOR_CARDS}

    Should Be Equal As Integers    ${TOTAL_CARDS}    ${quant_cards}

    IF    ${TOTAL_CARDS} > 0
        Scroll Element Into View    ${LOCATOR_CARDS}
    END

    Capture Page Screenshot


Quando criar um card em cada time disponível
    [Documentation]    Cria um card em cada time da lista do Page Object
    FOR    ${INDICE}    ${TIME}    IN ENUMERATE    @{TIMES_DISPONIVEIS}
        Log    Criando o card ${INDICE} no time ${TIME}
        Preencher formulário com dados fictícios
        Selecionar o time "${TIME}" na lista de opções do formulário
        Quando realizar o clique no botão "Criar Card"
    END


Então cada time terá um card
    [Documentation]    Verifica se cada time recebeu exatamente um card
    FOR    ${INDICE}    ${TIME}    IN ENUMERATE    @{TIMES_DISPONIVEIS}
        Então os "1" cards serão exibidos na seção do time "${TIME}"
    END

