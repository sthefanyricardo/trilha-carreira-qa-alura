*** Settings ***
Resource    ../../common/variables.resource
Resource    ../../common/libraries.resource


*** Keywords ***
Validar que a página contém o texto
    [Documentation]    Verifica se a página contém o texto especificado
    [Arguments]    ${TEXTO}
    Wait Until Page Contains    ${TEXTO}    timeout=10s


Validar que o elemento está visível na página
    [Documentation]    Verifica se o elemento está visível na página
    [Arguments]    ${ELEMENTO}
    Wait Until Element Is Visible    ${ELEMENTO}    timeout=10s


Rolar até o elemento
    [Documentation]    Rola a página até o elemento ficar visível na viewport (compatível com Chrome, Firefox e Edge)
    [Arguments]    ${ELEMENTO}
    ${WEBELEMENT}    Get WebElement    ${ELEMENTO}
    Execute Javascript    arguments[0].scrollIntoView({block: 'center'});    ARGUMENTS    ${WEBELEMENT}
