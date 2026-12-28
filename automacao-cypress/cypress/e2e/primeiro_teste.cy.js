describe('Testes E2E - AdoPet', () => {
  beforeEach(() => {
    cy.visit('https://adopet-frontend-cypress.vercel.app/')
  })

  it('Deve carregar a página inicial do AdoPet', () => {
    cy.url().should('include', 'adopet-frontend-cypress.vercel.app')
  })

})