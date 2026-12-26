*** Variables ***

${CAMPO_NOME}           id:form-nome
${CAMPO_CARGO}          id:form-cargo
${CAMPO_IMAGEM}         id:form-imagem
${CAMPO_TIME}           css:div.lista-suspensa select
${CAMPO_CARD}           id:form-botao
${CARD_COLABORADOR}     class:colaborador

${ERRO_CAMPO_NOME}      id:form-nome-erro
${ERRO_CAMPO_CARGO}     id:form-cargo-erro
${ERRO_CAMPO_TIME}      id:form-times-erro
${MSG_ERRO_NOME}        O campo nome deve ser preenchido
${MSG_ERRO_CARGO}       O campo cargo deve ser preenchido
${MSG_ERRO_TIME}        Selecione um time para essa pessoa

${OPCOES_SELECAO}       //option[contains(.,'{OPCOES}')]

${LOCALIZADOR_CARDS}    xpath://section[contains(concat(' ',normalize-space(@class),' '),' time ')][.//h3[normalize-space(.)='{time_especificado}']]//div[contains(concat(' ',normalize-space(@class),' '),' colaboradores ')]/div[contains(concat(' ',normalize-space(@class),' '),' colaborador ')]
