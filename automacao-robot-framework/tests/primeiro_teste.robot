*** Settings ***

Resource    ../resource/kws/primeiro_teste.resource

Test Setup    Abrir a aplicação Organo no navegador
Test Teardown    Fechar o navegador

*** Test Cases ***
CT01 - Acessar a página de cadastro

    Verificar se a aplicação Organo foi carregada corretamente

CT02 - Preencher os campos do formulário
    Preencher os campos do formulário na página inicial da aplicação Organo
