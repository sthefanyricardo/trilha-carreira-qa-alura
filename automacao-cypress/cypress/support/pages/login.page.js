import { LOGIN_ELEMENTS as el } from '../elements/login.elements'

class LoginPage {
  visitar() {
    cy.visit('/login')
    cy.url().should('include', '/login')
  }

  validarElementosVisiveis() {
    cy.get(el.inputEmail).should('be.visible')
    cy.get(el.inputSenha).should('be.visible')
    cy.get(el.botaoEntrar).should('be.visible').and('contain', 'Entrar')
    cy.get(el.linkEsqueciSenha).should('be.visible').and('contain', 'Esqueci minha senha')
    cy.get(el.linkCadastro).should('be.visible').and('contain', 'Faça seu cadastro')
  }

  validarCamposPrincipaisVisiveis() {
    cy.get(el.inputEmail).should('be.visible')
    cy.get(el.inputSenha).should('be.visible')
  }

  preencherEmail(email) {
    return cy.get(el.inputEmail).type(email)
  }

  preencherSenha(senha) {
    return cy.get(el.inputSenha).type(senha)
  }

  preencherFormulario({ email, senha } = {}) {
    if (email !== undefined && email !== '') {
      this.preencherEmail(email)
    }
    if (senha !== undefined && senha !== '') {
      this.preencherSenha(senha)
    }
  }

  submeter() {
    cy.get(el.botaoEntrar).click()
  }

  fazerLogin(dados) {
    this.preencherFormulario(dados)
    this.submeter()
  }

  alternarVisualizacaoSenha() {
    cy.get(el.inputSenha).siblings(el.iconeVisualizarSenha).click()
  }

  validarTipoCampoSenha(tipo) {
    cy.get(el.inputSenha).should('have.attr', 'type', tipo)
  }

  clicarEsqueciMinhaSenha() {
    cy.get(el.linkEsqueciSenha).should('have.attr', 'href', '#').click()
  }

  clicarFacaSeuCadastro() {
    cy.get(el.linkCadastro).click()
  }

  validarMensagemVisivel(mensagem) {
    cy.contains(mensagem).should('be.visible')
  }
}

export default new LoginPage()
