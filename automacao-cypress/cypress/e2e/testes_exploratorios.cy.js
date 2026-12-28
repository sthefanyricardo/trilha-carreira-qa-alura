import homePage from '../support/pages/home.page'
import loginPage from '../support/pages/login.page'


describe('Testes E2E - AdoPet', () => {
  context('Página principal', () => {
    beforeEach(() => {
      homePage.visitarPaginaInicial()
    })

    it('Deve clicar no botão "Ver pets disponíveis para adoção" e acessar a página /home', () => {
      homePage.clicarVerPets()
      homePage.validarListagemDePets()
    })

    it('Deve testar os botões do header (Mensagens e Tela inicial)', () => {
      homePage.clicarHeaderMensagens()
      cy.url().should('include', '/login')

      homePage.clicarHeaderHome()
      cy.url().should('eq', `${Cypress.config('baseUrl')}/`)
    })
  })

  context('Acesso direto às páginas', () => {
    it('Deve visitar a página /login do AdoPet', () => {
      loginPage.visitar()
      loginPage.validarCamposPrincipaisVisiveis()
    })

    it('Deve visitar a página /home do AdoPet', () => {
      homePage.visitarHome()
      cy.contains('Veja os amigos disponíveis para adoção!').should('be.visible')
      homePage.validarListagemDePets()
    })

    it('Deve visitar a página /home do AdoPet e clicar no botão "Falar com o responsável"', () => {
      homePage.visitarHome()
      homePage.clicarPrimeiroFalarComResponsavel()

      cy.url().should('include', '/login')
    })
  })

})
