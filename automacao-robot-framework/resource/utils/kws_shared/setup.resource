*** Settings ***
Resource    ../../common/variables.resource
Resource    ../../common/libraries.resource


*** Variables ***
${HEADLESS}    ${False}


*** Keywords ***
Obter opções do navegador
    [Documentation]    Retorna as opções headless compatíveis com Chrome, Firefox e Edge no CI
    [Arguments]    ${BROWSER}
    ${BROWSER_LOWER}    Evaluate    "${BROWSER}".strip().lower()
    IF    '${BROWSER_LOWER}' == 'firefox'
        RETURN    add_argument("-headless"); add_argument("--width=1920"); add_argument("--height=1080")
    ELSE
        RETURN    add_argument("--headless=new"); add_argument("--no-sandbox"); add_argument("--disable-dev-shm-usage"); add_argument("--disable-gpu"); add_argument("--window-size=1920,1080")
    END

Ajustar janela do navegador
    [Documentation]    Define tamanho Full HD em modo headless ou maximiza a janela localmente
    ${IS_HEADLESS}    Convert To Boolean    ${HEADLESS}
    IF    ${IS_HEADLESS}
        Set Window Size    1920    1080
    ELSE
        Maximize Browser Window
    END

Abrir o navegador
    [Documentation]    Abre o navegador
    [Arguments]    ${BROWSER}
    ${IS_HEADLESS}    Convert To Boolean    ${HEADLESS}
    IF    ${IS_HEADLESS}
        ${OPTIONS}    Obter opções do navegador    ${BROWSER}
        Open Browser    about:blank    ${BROWSER}    options=${OPTIONS}
    ELSE
        Open Browser    about:blank    ${BROWSER}
    END
    Ajustar janela do navegador

Ir para a url
    [Documentation]    Acessa a url informada
    [Arguments]    ${URL}
    Go To    ${URL}
    Ajustar janela do navegador

Abrir o navegador e acessar a url
    [Documentation]    Abre o navegador e acessa a url informada
    [Arguments]    ${BROWSER}    ${URL}
    ${IS_HEADLESS}    Convert To Boolean    ${HEADLESS}
    IF    ${IS_HEADLESS}
        ${OPTIONS}    Obter opções do navegador    ${BROWSER}
        Open Browser    ${URL}    ${BROWSER}    options=${OPTIONS}
    ELSE
        Open Browser    ${URL}    ${BROWSER}
    END
    Ajustar janela do navegador
