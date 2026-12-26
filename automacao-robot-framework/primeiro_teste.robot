*** Settings ***

Resource    ./resource/kws/primeiro_teste.resource

*** Test Cases ***
CT01 - Acessar a página de cadastro
    Abrir o Organo no navegador

CT02 - Preencher os campos do formulário
    Preencher os campos do formulário
