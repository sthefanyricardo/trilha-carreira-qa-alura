describe('Funcionalidade: Cadastro no site AdoPet', () => {

  beforeEach(() => {
    cy.visit('https://adopet-frontend-cypress.vercel.app/')
    cy.title().should('eq', 'AdoPet')
    cy.get('[data-test="register-button"]').click()
    cy.url().should('include', '/cadastro')
  })

  it('Deve exibir todos os campos obrigatórios e o botão Cadastrar no formulário', () => {
    cy.get('[data-test="input-name"]').should('be.visible')
    cy.get('[data-test="input-email"]').should('be.visible')
    cy.get('[data-test="input-password"]').should('be.visible')
    cy.get('[data-test="input-confirm-password"]').should('be.visible')
    cy.get('[data-test="submit-button"]').should('be.visible').and('contain', 'Cadastrar')
  })

  it('Deve realizar um cadastro no site com sucesso', () => {
    const emailUnico = `ana.teste.${Date.now()}@email.com`

    cy.intercept('POST', '**/adotante/register').as('postCadastro')

    cy.get('[data-test="input-name"]').type('Ana de Jesus')
    cy.get('[data-test="input-email"]').type(emailUnico)
    cy.get('[data-test="input-password"]').type('Senha123')
    cy.get('[data-test="input-confirm-password"]').type('Senha123')
    cy.get('[data-test="submit-button"]').click()

    cy.wait('@postCadastro', { timeout: 30000 })
      .its('response.statusCode')
      .should('be.oneOf', [200, 201])
    cy.url().should('include', '/login')
  })

  it('Deve exibir mensagens de erro ao enviar o formulário com campos obrigatórios vazios', () => {
    cy.get('[data-test="submit-button"]').click()

    cy.contains('É necessário informar um endereço de email').should('be.visible')
    cy.contains('Crie uma senha').should('be.visible')
    cy.contains('Repita a senha criada acima').should('be.visible')
    cy.url().should('include', '/cadastro')
  })

  it('Deve exibir mensagem de erro ao informar um e-mail inválido', () => {
    cy.get('[data-test="input-name"]').type('Ana de Jesus')
    cy.get('[data-test="input-email"]').type('usuario@dominio')
    cy.get('[data-test="input-password"]').type('Senha123')
    cy.get('[data-test="input-confirm-password"]').type('Senha123')
    cy.get('[data-test="submit-button"]').click()

    cy.contains('Por favor, verifique o email digitado').should('be.visible')
  })

  context('Regras de validação do campo Senha', () => {
    const senhasInvalidas = [
      { descricao: 'sem letra maiúscula', valor: 'senha123' },
      { descricao: 'sem número', valor: 'Senhasemnum' },
      { descricao: 'com menos de 6 caracteres', valor: 'Ab123' },
      { descricao: 'com mais de 15 caracteres', valor: 'SenhaMuitoLonga123' },
    ]

    senhasInvalidas.forEach(({ descricao, valor }) => {
      it(`Deve rejeitar senha ${descricao}`, () => {
        cy.get('[data-test="input-name"]').type('Ana de Jesus')
        cy.get('[data-test="input-email"]').type('ana@email.com')
        cy.get('[data-test="input-password"]').type(valor)
        cy.get('[data-test="input-confirm-password"]').type(valor)
        cy.get('[data-test="submit-button"]').click()

        cy.contains(
          'A senha deve conter pelo menos uma letra maiúscula, um número e ter entre 6 e 15 caracteres'
        ).should('be.visible')
      })
    })
  })

  it('Deve exibir erro quando o campo Confirmação de Senha não for preenchido', () => {
    cy.get('[data-test="input-name"]').type('Ana de Jesus')
    cy.get('[data-test="input-email"]').type('ana@email.com')
    cy.get('[data-test="input-password"]').type('Senha123')
    cy.get('[data-test="submit-button"]').click()

    cy.contains('Repita a senha criada acima').should('be.visible')
  })

  it('Deve exibir erro quando Senha e Confirmação de Senha forem diferentes', () => {
    cy.get('[data-test="input-name"]').type('Ana de Jesus')
    cy.get('[data-test="input-email"]').type('ana@email.com')
    cy.get('[data-test="input-password"]').type('Senha123')
    cy.get('[data-test="input-confirm-password"]').type('Senha456')
    cy.get('[data-test="submit-button"]').click()

    cy.contains('As senhas não batem').should('be.visible')
  })

  it('Deve mascarar os campos de senha e alternar a visualização pelo botão de exibir senha', () => {
    cy.get('[data-test="input-password"]')
      .type('Senha123')
      .should('have.attr', 'type', 'password')

    cy.get('[data-test="input-confirm-password"]')
      .type('Senha123')
      .should('have.attr', 'type', 'password')

    cy.get('[data-test="input-password"]').siblings('.pass__view').click()
    cy.get('[data-test="input-password"]').should('have.attr', 'type', 'text')

    cy.get('[data-test="input-confirm-password"]').siblings('.pass__view').click()
    cy.get('[data-test="input-confirm-password"]').should('have.attr', 'type', 'text')

    cy.get('[data-test="input-password"]').siblings('.pass__view').click()
    cy.get('[data-test="input-password"]').should('have.attr', 'type', 'password')

    cy.get('[data-test="input-confirm-password"]').siblings('.pass__view').click()
    cy.get('[data-test="input-confirm-password"]').should('have.attr', 'type', 'password')
  })

  context('Regras de validação do campo Nome', () => {
    it('Deve impedir o envio do formulário quando o campo Nome estiver vazio', () => {
      cy.intercept('POST', '**/adotante/register').as('postCadastro')

      cy.get('[data-test="input-email"]').type('ana@email.com')
      cy.get('[data-test="input-password"]').type('Senha123')
      cy.get('[data-test="input-confirm-password"]').type('Senha123')
      cy.get('[data-test="submit-button"]').click()

      cy.url().should('include', '/cadastro')
      cy.get('@postCadastro.all').should('have.length', 0)
    })

    const nomesAceitosPelaRegraAtual = [
      { descricao: 'um espaço em branco', valor: ' ' },
      { descricao: 'caracteres especiais', valor: '!@#$%&*' },
    ]

    nomesAceitosPelaRegraAtual.forEach(({ descricao, valor }) => {
      it(`Deve aceitar o preenchimento do campo Nome com ${descricao}`, () => {
        cy.intercept('POST', '**/adotante/register', {
          statusCode: 201,
          body: {},
        }).as('postCadastro')

        cy.get('[data-test="input-name"]').type(valor).should('have.value', valor)
        cy.get('[data-test="input-email"]').type('ana@email.com')
        cy.get('[data-test="input-password"]').type('Senha123')
        cy.get('[data-test="input-confirm-password"]').type('Senha123')
        cy.get('[data-test="submit-button"]').click()

        cy.wait('@postCadastro')
        cy.url().should('include', '/login')
      })
    })
  })

})
