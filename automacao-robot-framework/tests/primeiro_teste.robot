*** Settings ***

Resource    ../resource/kws/primeiro_teste.resource

Test Teardown    Fechar o navegador

*** Test Cases ***

CT01 - Acessar a aplicação Organo

    Verificar se a aplicação Organo foi carregada corretamente

CT02 - Avessar a aplicação Organo e preencher o formulário
    Dado que eu acesse o Organo
    E preencha os campos do formulário
    E clique no botão Criar Card
    Então identificar o card no time esperado
