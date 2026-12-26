*** Settings ***
Resource    ../resource/kws/e2e_testes_organo.resource

Test Setup    Abrir a aplicação Organo no navegador
Test Teardown    Fechar o navegador


*** Test Cases ***

CT01 - Acessar a aplicação Organo
    [Documentation]    Acessa a aplicação Organo e verifica se a página inicial foi carregada corretamente    
    Dado que eu esteja na aplicação Organo e valido a página inicial

CT02 - Acessar a aplicação Organo e preencher o formulário com sucesso
    [Documentation]    Acessa a aplicação Organo, preenche o formulário e verifica se o card foi criado na seção do time esperado
    Dado que eu esteja na aplicação Organo e preencha os campos do formulário
    Quando realizar o clique no botão "Criar Card"
    Então um card será criado na seção do time esperado

CT03 - Acessar a aplicação Organo e não preencher os campos obrigatórios do formulário
    [Documentation]    Acessa a aplicação Organo, mantém os campos obrigatórios vazios e verifica se a mensagem de erro é exibida informando quais 
    ...    são os campos obrigatórios
    Dado que eu esteja na aplicação Organo e não preencho os campos do formulário
    Quando realizar o clique no botão "Criar Card"
    Então uma mensagem de erro será exibida informando quais são os campos obrigatórios

CT04 - Acessar a aplicação Organo e preencher somente os campos obrigatórios do formulario
    [Documentation]    Acessa a aplicação Organo, preenche somente os campos obrigatórios do formulário e verifica se o card foi criado na seção do 
    ...    time esperado
    Dado que eu esteja na aplicação Organo e preencha somente os campos obrigatórios do formulario
    Quando realizar o clique no botão "Criar Card"
    Então um card será criado na seção do time esperado

CT05 - Acessar a aplicação Organo sem preencher o campo nome no formulário
    [Documentation]    Acessa a aplicação Organo, preenche os campos obrigatórios no formulário exceto o campo nome e verifica se a mensagem de erro 
    ...    é exibida no campo nome
    Dado que eu preencha os campos obrigatórios no formulário exceto o campo nome
    Quando realizar o clique no botão "Criar Card"
    Então será exibida uma mensagem de erro no campo nome

CT06 - Acessar a aplicação Organo sem preencher o campo cargo no formulário
    [Documentation]    Acessa a aplicação Organo, preenche os campos obrigatórios no formulário exceto o campo cargo e verifica se a mensagem de erro 
    ...    é exibida no campo cargo
    Dado que eu preencha os campos obrigatórios no formulário exceto o campo cargo
    Quando realizar o clique no botão "Criar Card"
    Então será exibida uma mensagem de erro no campo cargo

CT07 - Acessar a aplicação Organo sem selecionar o campo time no formulário
    [Documentation]    Acessa a aplicação Organo, preenche os campos obrigatórios no formulário exceto o campo time e verifica se a mensagem de erro 
    ...    é exibida na lista de opções de time
    Dado que eu preencha os campos obrigatórios no formulário e não selecione um time na lista de opções
    Quando realizar o clique no botão "Criar Card"
    Então será exibida uma mensagem de erro na lista de opções de time

CT08 - Acessar a aplicação Organo e criar mais de um card no time Programação com sucesso
    [Documentation]    Cria três cards no time Programação e verifica se todos aparecem na seção do time
    Dado que eu esteja na aplicação Organo e valido a página inicial
    Quando criar "3" cards no time "Programação"
    Então os "3" cards serão exibidos na seção do time "Programação"

CT09 - Acessar a aplicação Organo e criar mais de um card no time Front-End com sucesso
    [Documentation]    Cria dois cards no time Front-End e verifica a quantidade na seção correta
    Dado que eu esteja na aplicação Organo e valido a página inicial
    Quando criar "2" cards no time "Front-End"
    Então os "2" cards serão exibidos na seção do time "Front-End"

CT10 - Acessar a aplicação Organo e criar um card para todos os times com sucesso
    [Documentation]    Cria um card para cada time disponível e verifica se cada time possui um card na seção correta
    Dado que eu esteja na aplicação Organo e valido a página inicial
    Quando criar um card em cada time disponível
    Então cada time terá um card

