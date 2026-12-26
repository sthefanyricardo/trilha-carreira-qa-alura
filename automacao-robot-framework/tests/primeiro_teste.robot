*** Settings ***

Resource    ../resource/kws/primeiro_teste.resource

Test Setup    Abrir a aplicação Organo no navegador
Test Teardown    Fechar o navegador

*** Test Cases ***

CT01 - Acessar a aplicação Organo

    Verificar se a aplicação Organo foi carregada corretamente

CT02 - Avessar a aplicação Organo e preencher o formulário
    E preencha os campos do formulário
    E clique no botão Criar Card
    Então identificar o card no time esperado
