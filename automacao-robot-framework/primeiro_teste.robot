*** Settings ***

Resource    ./resource/kws/primeiro_teste.resource

*** Test Cases ***
CT01 - Acessar a página de cadastro
    Abrir a aplicação Organo no navegador

    Verificar se a aplicação Organo foi carregada corretamente

CT02 - Preencher os campos do formulário
    Preencher os campos do formulário
