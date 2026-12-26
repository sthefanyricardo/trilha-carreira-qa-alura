*** Settings ***
Resource    ../../common/variables.resource
Resource    ../../common/libraries.resource


*** Keywords ***
Validar que a página contém o texto    
    [Documentation]    Verifica se a página contém o texto especificado
    [Arguments]    ${TEXTO}
    
    Wait Until Page Contains    ${TEXTO}    timeout=10s


