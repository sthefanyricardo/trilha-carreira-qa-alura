describe('Testes E2E - AdoPet', () => {
  beforeEach(() => {
    cy.visit('https://adopet-frontend-cypress.vercel.app/')
  })

  it('Verificar o título da página inicial do AdoPet', () => {
    cy.title().should('eq', 'AdoPet')
  })

})