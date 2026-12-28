import homePage from '../support/pages/home.page'
import loginPage from '../support/pages/login.page'

describe('Testes E2E - AdoPet', () => {
  context('Página principal', () => {
    beforeEach(() => {
      homePage.visitarPaginaInicial()
    })

    it('Deve verificar se o title com o texto "AdoPet" está presente no HTML', () => {
      homePage.validarTitulo('AdoPet')
    })

    it('Deve verificar se o texto "Quem ama adota!" está presente no HTML', () => {
      homePage.validarTextoVisivel('Quem ama adota!')
    })

    it('Deve verificar se o texto de boas-vindas sobre adoção está presente no HTML', () => {
      homePage.validarTextoVisivel(
        'Adotar pode mudar uma vida. Que tal buscar seu novo melhor amigo hoje? Vem com a gente!'
      )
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

  context('Página /login', () => {
    beforeEach(() => {
      loginPage.visitar()
    })

    it('Deve visitar a página /login do AdoPet', () => {
      loginPage.validarCamposPrincipaisVisiveis()
    })
  })

  context('Página /home', () => {
    beforeEach(() => {
      homePage.visitarHome()
    })

    it('Deve visitar a página /home do AdoPet', () => {
      homePage.validarTextoVisivel('Veja os amigos disponíveis para adoção!')
      homePage.validarListagemDePets()
    })

    it('Deve visitar a página /home do AdoPet e clicar no botão "Falar com o responsável"', () => {
      homePage.clicarPrimeiroFalarComResponsavel()

      cy.url().should('include', '/login')
    })
  })
})
