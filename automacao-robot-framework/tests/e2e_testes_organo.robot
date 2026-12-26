*** Settings ***

Resource    ../resource/kws/e2e_testes_organo.resource

Test Setup    Abrir a aplicação Organo no navegador
Test Teardown    Fechar o navegador


*** Test Cases ***

CT01 - Acessar a aplicação Organo
    Dado que eu esteja na aplicação Organo posso verificar se a aplicação Organo foi carregada corretamente

CT02 - Acessar a aplicação Organo e preencher o formulário com sucesso
    Dado que eu esteja na aplicação Organo e preencha os campos do formulário
    Quando realizar o clique no botão "Criar Card"
    Então um card será criado no time esperado

CT03 - Acessar a aplicação Organo e não preencher os campos obrigatórios do formulário
    Dado que eu esteja na aplicação Organo e não preencho os campos do formulário
    Quando realizar o clique no botão "Criar Card"
    Então uma mensagem de erro será exibida informando quais são os campos obrigatórios

CT04 - Acessar a aplicação Organo e preencher somente os campos obrigatórios do formulario
    Dado que eu esteja na aplicação Organo e preencha somente os campos obrigatórios do formulario
    Quando realizar o clique no botão "Criar Card"
    Então um card será criado no time esperado

CT05 - Acessar a aplicação Organo sem preencher o nome
    Dado que eu preencha os campos obrigatórios exceto o nome
    Quando realizar o clique no botão "Criar Card"
    Então o campo nome deve exibir a mensagem de erro

CT06 - Acessar a aplicação Organo sem preencher o cargo
    Dado que eu preencha os campos obrigatórios exceto o cargo
    Quando realizar o clique no botão "Criar Card"
    Então o campo cargo deve exibir a mensagem de erro

CT07 - Acessar a aplicação Organo sem selecionar um time
    Dado que eu preencha os campos obrigatórios exceto o time
    Quando realizar o clique no botão "Criar Card"
    Então o campo time deve exibir a mensagem de erro

CT08 - Enviar o formulário com nome composto apenas por espaços
    Dado que eu preencha o nome com apenas espaços
    Quando realizar o clique no botão "Criar Card"
    Então o campo nome deve exibir a mensagem de erro

CT09 - Enviar o formulário com cargo composto apenas por espaços
    Dado que eu preencha o cargo com apenas espaços
    Quando realizar o clique no botão "Criar Card"
    Então o campo cargo deve exibir a mensagem de erro

