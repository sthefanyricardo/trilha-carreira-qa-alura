import { CADASTRO_ELEMENTS as el } from '../elements/cadastro.elements'

class CadastroPage {
  validarElementosVisiveis() {
    cy.get(el.inputNome).should('be.visible')
    cy.get(el.inputEmail).should('be.visible')
    cy.get(el.inputSenha).should('be.visible')
    cy.get(el.inputConfirmarSenha).should('be.visible')
    cy.get(el.botaoCadastrar).should('be.visible').and('contain', 'Cadastrar')
  }

  preencherNome(nome) {
    return cy.get(el.inputNome).type(nome)
  }

  preencherEmail(email) {
    return cy.get(el.inputEmail).type(email)
  }

  preencherSenha(senha) {
    return cy.get(el.inputSenha).type(senha)
  }

  preencherConfirmacaoSenha(confirmacaoSenha) {
    return cy.get(el.inputConfirmarSenha).type(confirmacaoSenha)
  }

  preencherFormulario({ nome, email, senha, confirmacaoSenha } = {}) {
    if (nome !== undefined && nome !== '') {
      this.preencherNome(nome)
    }
    if (email !== undefined && email !== '') {
      this.preencherEmail(email)
    }
    if (senha !== undefined && senha !== '') {
      this.preencherSenha(senha)
    }
    if (confirmacaoSenha !== undefined && confirmacaoSenha !== '') {
      this.preencherConfirmacaoSenha(confirmacaoSenha)
    }
  }

  submeter() {
    cy.get(el.botaoCadastrar).click()
  }

  cadastrar(dados) {
    this.preencherFormulario(dados)
    this.submeter()
  }

  alternarVisualizacaoSenha() {
    cy.get(el.inputSenha).siblings(el.iconeVisualizarSenha).click()
  }

  alternarVisualizacaoConfirmacaoSenha() {
    cy.get(el.inputConfirmarSenha).siblings(el.iconeVisualizarSenha).click()
  }

  validarTipoCampoSenha(tipo) {
    cy.get(el.inputSenha).should('have.attr', 'type', tipo)
  }

  validarTipoCampoConfirmacaoSenha(tipo) {
    cy.get(el.inputConfirmarSenha).should('have.attr', 'type', tipo)
  }

  validarMensagemVisivel(mensagem) {
    cy.contains(mensagem).should('be.visible')
  }
}

export default new CadastroPage()
