describe('Testes E2E - AdoPet', () => {

  context('Página principal', () => {
    beforeEach(() => {
      cy.visit('https://adopet-frontend-cypress.vercel.app/')
      cy.title().should('eq', 'AdoPet')
    })

    it('Deve clicar no botão "Ver pets disponíveis para adoção" e acessar a página /home', () => {
      cy.contains('a', 'Ver pets disponíveis para adoção').click()

      cy.url().should('include', '/home')
      cy.get('.card').should('have.length.greaterThan', 0)
    })

    it('Deve testar os botões do header (Mensagens e Tela inicial)', () => {
      cy.get('.header__message').should('be.visible').click()
      cy.url().should('include', '/login')

      cy.get('.header__home').should('be.visible').click()
      cy.url().should('eq', 'https://adopet-frontend-cypress.vercel.app/')
    })
  })

  context('Acesso direto às páginas', () => {
    it('Deve visitar a página /login do AdoPet', () => {
      cy.visit('https://adopet-frontend-cypress.vercel.app/login')

      cy.url().should('include', '/login')
      cy.get('[data-test="input-loginEmail"]').should('be.visible')
      cy.get('[data-test="input-loginPassword"]').should('be.visible')
    })

    it('Deve visitar a página /home do AdoPet', () => {
      cy.visit('https://adopet-frontend-cypress.vercel.app/home')

      cy.url().should('include', '/home')
      cy.contains('Veja os amigos disponíveis para adoção!').should('be.visible')
      cy.get('.card').should('have.length.greaterThan', 0)
    })

    it('Deve visitar a página /home do AdoPet e clicar no botão "Falar com o responsável"', () => {
      cy.visit('https://adopet-frontend-cypress.vercel.app/home')

      cy.get('.card__contact')
        .first()
        .should('be.visible')
        .and('contain', 'Falar com responsável')
        .click()

      cy.url().should('include', '/login')
    })
  })

})
