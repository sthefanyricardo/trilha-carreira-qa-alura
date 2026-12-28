import homePage from '../support/pages/home.page'
import cadastroPage from '../support/pages/cadastro.page'


describe('Funcionalidade: Cadastro no site AdoPet', () => {
  beforeEach(() => {
    homePage.visitarPaginaInicial()
    homePage.irParaCadastro()
  })

  it('Deve exibir todos os campos obrigatórios e o botão Cadastrar no formulário', () => {
    cadastroPage.validarElementosVisiveis()
  })

  it('Deve realizar um cadastro no site com sucesso', () => {
    const emailUnico = `ana.teste.${Date.now()}@email.com`

    cy.intercept('POST', '**/adotante/register').as('postCadastro')

    cy.cadastrar('Ana de Jesus', emailUnico, 'Senha123')

    cy.wait('@postCadastro', { responseTimeout: 90000 })
      .its('response.statusCode')
      .should('be.oneOf', [200, 201])
    cy.url().should('include', '/login')
  })

  it('Deve exibir mensagens de erro ao enviar o formulário com campos obrigatórios vazios', () => {
    cadastroPage.submeter()

    cadastroPage.validarMensagemVisivel('É necessário informar um endereço de email')
    cadastroPage.validarMensagemVisivel('Crie uma senha')
    cadastroPage.validarMensagemVisivel('Repita a senha criada acima')
    cy.url().should('include', '/cadastro')
  })

  it('Deve exibir mensagem de erro ao informar um e-mail inválido', () => {
    cy.cadastrar('Ana de Jesus', 'usuario@dominio', 'Senha123')

    cadastroPage.validarMensagemVisivel('Por favor, verifique o email digitado')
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
        cy.cadastrar('Ana de Jesus', 'ana@email.com', valor)

        cadastroPage.validarMensagemVisivel(
          'A senha deve conter pelo menos uma letra maiúscula, um número e ter entre 6 e 15 caracteres'
        )
      })
    })
  })

  it('Deve exibir erro quando o campo Confirmação de Senha não for preenchido', () => {
    cadastroPage.cadastrar({
      nome: 'Ana de Jesus',
      email: 'ana@email.com',
      senha: 'Senha123',
    })

    cadastroPage.validarMensagemVisivel('Repita a senha criada acima')
  })

  it('Deve exibir erro quando Senha e Confirmação de Senha forem diferentes', () => {
    cy.cadastrar('Ana de Jesus', 'ana@email.com', 'Senha123', 'Senha456')

    cadastroPage.validarMensagemVisivel('As senhas não batem')
  })

  it('Deve mascarar os campos de senha e alternar a visualização pelo botão de exibir senha', () => {
    cadastroPage.preencherSenha('Senha123')
    cadastroPage.validarTipoCampoSenha('password')

    cadastroPage.preencherConfirmacaoSenha('Senha123')
    cadastroPage.validarTipoCampoConfirmacaoSenha('password')

    cadastroPage.alternarVisualizacaoSenha()
    cadastroPage.validarTipoCampoSenha('text')

    cadastroPage.alternarVisualizacaoConfirmacaoSenha()
    cadastroPage.validarTipoCampoConfirmacaoSenha('text')

    cadastroPage.alternarVisualizacaoSenha()
    cadastroPage.validarTipoCampoSenha('password')

    cadastroPage.alternarVisualizacaoConfirmacaoSenha()
    cadastroPage.validarTipoCampoConfirmacaoSenha('password')
  })

  context('Regras de validação do campo Nome', () => {
    it('Deve impedir o envio do formulário quando o campo Nome estiver vazio', () => {
      cy.intercept('POST', '**/adotante/register').as('postCadastro')

      cadastroPage.cadastrar({
        email: 'ana@email.com',
        senha: 'Senha123',
        confirmacaoSenha: 'Senha123',
      })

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

        cadastroPage.preencherNome(valor).should('have.value', valor)
        cadastroPage.cadastrar({
          email: 'ana@email.com',
          senha: 'Senha123',
          confirmacaoSenha: 'Senha123',
        })

        cy.wait('@postCadastro')
        cy.url().should('include', '/login')
      })
    })
  })

})
