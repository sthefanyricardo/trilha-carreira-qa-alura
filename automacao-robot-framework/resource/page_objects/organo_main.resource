*** Variables ***

${CAMPO_NOME}    id:form-nome
${CAMPO_CARGO}    id:form-cargo
${CAMPO_IMAGEM}    id:form-imagem
${CAMPO_TIME}    class:lista-suspensa
${CAMPO_CARD}    id:form-botao
${CARD_COLABORADOR}    class:colaborador

${ERRO_CAMPO_NOME}    id:form-nome-erro
${ERRO_CAMPO_CARGO}    id:form-cargo-erro
${ERRO_CAMPO_TIME}    id:form-times-erro
${MSG_ERRO_NOME}    O campo nome deve ser preenchido
${MSG_ERRO_CARGO}    O campo cargo deve ser preenchido
${MSG_ERRO_TIME}    Selecione um time para essa pessoa

${PROGRAMACAO}    //option[contains(.,'Programação')]
${FRONT_END}    //option[contains(.,'Front-End')]
${DADOS}    //option[contains(.,'Data Science')]
${DEVOPS}    //option[contains(.,'Devops')]
${UX}    //option[contains(.,'UX e Design')]
${MOBILE}    //option[contains(.,'Mobile')]
${INOVACAO}    //option[contains(.,'Inovação e Gestão')]

${CARDS_PROGRAMACAO}    xpath://section[@class='time'][.//h3[normalize-space(.)='Programação']]//div[@class='colaborador']
