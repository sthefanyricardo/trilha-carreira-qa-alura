describe('Funcionalidade: Login no site AdoPet', () => {
  const usuarioValido = {
    nome: 'Ana de Jesus',
    email: `ana.qa.testes.${Date.now()}@email.com`,
    password: 'Senha123',
  }

  before(() => {
    cy.request({
      method: 'POST',
      url: 'https://adopet-api-i8qu.onrender.com/adotante/register',
      body: usuarioValido,
      timeout: 30000,
    }).its('status').should('be.oneOf', [200, 201])
  })

  beforeEach(() => {
    cy.visit('https://adopet-frontend-cypress.vercel.app/')
    cy.get('[data-test="login-button"]').click()
    cy.url().should('include', '/login')
  })

  it('Deve exibir os campos, botão Entrar e links na página de login', () => {
    cy.get('[data-test="input-loginEmail"]').should('be.visible')
    cy.get('[data-test="input-loginPassword"]').should('be.visible')
    cy.get('[data-test="submit-button"]').should('be.visible').and('contain', 'Entrar')
    cy.get('a.register__forgot').should('be.visible').and('contain', 'Esqueci minha senha')
    cy.get('[data-test="link-cadastro"]').should('be.visible').and('contain', 'Faça seu cadastro')
  })

  it('Deve realizar login no site com sucesso e redirecionar para a página Home', () => {
    cy.intercept('POST', '**/adotante/login').as('postLogin')

    cy.get('[data-test="input-loginEmail"]').type(usuarioValido.email)
    cy.get('[data-test="input-loginPassword"]').type(usuarioValido.password)
    cy.get('[data-test="submit-button"]').click()

    cy.wait('@postLogin', { timeout: 30000 })
      .its('response.statusCode')
      .should('be.oneOf', [200, 201])
    cy.url().should('include', '/home')
  })

  it('Deve exibir mensagens de erro ao tentar fazer login sem preencher os campos obrigatórios', () => {
    cy.get('[data-test="submit-button"]').click()

    cy.contains('É necessário informar um endereço de email').should('be.visible')
    cy.contains('Insira sua senha').should('be.visible')
    cy.url().should('include', '/login')
  })

  it('Deve exibir mensagem de erro ao informar um e-mail inválido', () => {
    cy.get('[data-test="input-loginEmail"]').type('usuario@dominio')
    cy.get('[data-test="input-loginPassword"]').type('Senha123')
    cy.get('[data-test="submit-button"]').click()

    cy.contains('Por favor, verifique o email digitado').should('be.visible')
  })

  it('Deve exibir mensagem de erro ao informar uma senha fora do padrão exigido', () => {
    cy.get('[data-test="input-loginEmail"]').type(usuarioValido.email)
    cy.get('[data-test="input-loginPassword"]').type('123')
    cy.get('[data-test="submit-button"]').click()

    cy.contains(
      'A senha deve conter pelo menos uma letra maiúscula, um número e ter entre 6 e 15 caracteres'
    ).should('be.visible')
  })

  it('Deve exibir mensagem de erro ao informar uma senha incorreta', () => {
    cy.intercept('POST', '**/adotante/login').as('postLogin')

    cy.get('[data-test="input-loginEmail"]').type(usuarioValido.email)
    cy.get('[data-test="input-loginPassword"]').type('SenhaErrada1')
    cy.get('[data-test="submit-button"]').click()

    cy.wait('@postLogin', { timeout: 30000 })
    cy.contains('Falha no login. Consulte suas credenciais.').should('be.visible')
    cy.url().should('include', '/login')
  })

  it('Deve mascarar o campo de senha e alternar a visualização pelo botão de exibir senha', () => {
    cy.get('[data-test="input-loginPassword"]')
      .type('Senha123')
      .should('have.attr', 'type', 'password')

    cy.get('[data-test="input-loginPassword"]').siblings('.pass__view').click()
    cy.get('[data-test="input-loginPassword"]').should('have.attr', 'type', 'text')

    cy.get('[data-test="input-loginPassword"]').siblings('.pass__view').click()
    cy.get('[data-test="input-loginPassword"]').should('have.attr', 'type', 'password')
  })

  it('Deve manter o usuário na página de login ao clicar em "Esqueci minha senha" (não implementado)', () => {
    cy.get('a.register__forgot')
      .should('have.attr', 'href', '#')
      .click()

    cy.url().should('include', '/login')
  })

  it('Deve redirecionar para a tela de cadastro ao clicar em "Faça seu cadastro"', () => {
    cy.get('[data-test="link-cadastro"]').click()

    cy.url().should('include', '/cadastro')
  })

})
