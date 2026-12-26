*** Settings ***

Resource    ./resource/kws/primeiro_teste.resource

*** Test Cases ***
CT01 - Acessar a página de cadastro
    Abrir a aplicação no navegador    http://localhost:3000    Chrome

    Verificar se a página foi carregada    Preencha os dados para criar o card do colaborador


CT02 - Preencher os campos do formulário
    Preencher os campos do formulário
