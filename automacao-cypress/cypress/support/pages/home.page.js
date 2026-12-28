import { HOME_ELEMENTS as el } from '../elements/home.elements'

class HomePage {
  visitarPaginaInicial() {
    cy.visit('/')
  }

  visitarHome() {
    cy.visit('/home')
  }

  validarTitulo(titulo = 'AdoPet') {
    cy.title().should('eq', titulo)
  }

  validarTextoVisivel(texto) {
    cy.contains(texto).should('be.visible')
  }

  clicarVerPets() {
    cy.contains('a', el.botaoVerPets).click()
  }

  irParaCadastro() {
    cy.get(el.botaoCadastrar).click()
    cy.url().should('include', '/cadastro')
  }

  irParaLogin() {
    cy.get(el.botaoFazerLogin).click()
    cy.url().should('include', '/login')
  }

  clicarHeaderMensagens() {
    cy.get(el.headerMensagem).should('be.visible').click()
  }

  clicarHeaderHome() {
    cy.get(el.headerHome).should('be.visible').click()
  }

  validarListagemDePets() {
    cy.url().should('include', '/home')
    cy.get(el.cardPet).should('have.length.greaterThan', 0)
  }

  clicarPrimeiroFalarComResponsavel() {
    cy.get(el.linkFalarResponsavel)
      .first()
      .should('be.visible')
      .and('contain', 'Falar com responsável')
      .click()
  }
}

export default new HomePage()
