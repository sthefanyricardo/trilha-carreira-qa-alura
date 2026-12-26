*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        http://localhost:3000
${BROWSER}    Chrome

*** Test Cases ***
Abrir o Organo no navegador
    Open Browser    ${URL}    ${BROWSER}

    Wait Until Page Contains    Preencha os dados para criar o card do colaborador    timeout=10s

    Close Browser
