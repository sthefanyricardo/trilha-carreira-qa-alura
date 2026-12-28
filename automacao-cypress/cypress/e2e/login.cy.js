import homePage from '../support/pages/home.page'
import loginPage from '../support/pages/login.page'

describe('Funcionalidade: Login no site AdoPet', () => {
  const criarUsuarioValido = () => ({
    nome: 'Ana de Jesus',
    email: `ana.qa.testes.${Date.now()}@email.com`,
    password: 'Senha123',
  })

  beforeEach(() => {
    homePage.visitarPaginaInicial()
  })

  context('Fluxo padrão pelo botão "Fazer login"', () => {
    beforeEach(() => {
      homePage.irParaLogin()
    })

    it('Deve exibir os campos, botão Entrar e links na página de login', () => {
      loginPage.validarElementosVisiveis()
    })

    it('Deve realizar login no site com sucesso e redirecionar para a página Home', () => {
      const usuario = criarUsuarioValido()

      cy.registrarUsuarioViaApi(usuario)
        .its('status')
        .should('be.oneOf', [200, 201])

      cy.intercept('POST', '**/adotante/login').as('postLogin')

      cy.login(usuario.email, usuario.password)

      cy.wait('@postLogin', { responseTimeout: 90000 })
        .its('response.statusCode')
        .should('be.oneOf', [200, 201])
      cy.url().should('include', '/home')
    })

    it('Deve exibir mensagens de erro ao tentar fazer login sem preencher os campos obrigatórios', () => {
      loginPage.submeter()

      loginPage.validarMensagemVisivel('É necessário informar um endereço de email')
      loginPage.validarMensagemVisivel('Insira sua senha')
      cy.url().should('include', '/login')
    })

    it('Deve exibir mensagem de erro ao informar um e-mail inválido', () => {
      cy.login('usuario@dominio', 'Senha123')

      loginPage.validarMensagemVisivel('Por favor, verifique o email digitado')
    })

    it('Deve exibir mensagem de erro ao informar uma senha fora do padrão exigido', () => {
      cy.login('ana@email.com', '123')

      loginPage.validarMensagemVisivel(
        'A senha deve conter pelo menos uma letra maiúscula, um número e ter entre 6 e 15 caracteres'
      )
    })

    it('Deve exibir mensagem de erro ao informar uma senha incorreta', () => {
      cy.intercept('POST', '**/adotante/login').as('postLogin')

      cy.login('ana.nao.cadastrada@email.com', 'SenhaErrada1')

      cy.wait('@postLogin', { responseTimeout: 90000 })
      loginPage.validarMensagemVisivel('Falha no login. Consulte suas credenciais.')
      cy.url().should('include', '/login')
    })

    it('Deve mascarar o campo de senha e alternar a visualização pelo botão de exibir senha', () => {
      loginPage.preencherSenha('Senha123')
      loginPage.validarTipoCampoSenha('password')

      loginPage.alternarVisualizacaoSenha()
      loginPage.validarTipoCampoSenha('text')

      loginPage.alternarVisualizacaoSenha()
      loginPage.validarTipoCampoSenha('password')
    })

    it('Deve manter o usuário na página de login ao clicar em "Esqueci minha senha" (não implementado)', () => {
      loginPage.clicarEsqueciMinhaSenha()

      cy.url().should('include', '/login')
    })

    it('Deve redirecionar para a tela de cadastro ao clicar em "Faça seu cadastro"', () => {
      loginPage.clicarFacaSeuCadastro()

      cy.url().should('include', '/cadastro')
    })
  })

  context('Fluxo alternativo pelo ícone de mensagens no header', () => {
    beforeEach(() => {
      homePage.clicarHeaderMensagens()
      cy.url().should('include', '/login')
    })

    it('Deve realizar login com sucesso ao acessar pelo ícone de mensagem no header', () => {
      const usuario = criarUsuarioValido()

      cy.registrarUsuarioViaApi(usuario)
        .its('status')
        .should('be.oneOf', [200, 201])

      cy.intercept('POST', '**/adotante/login').as('postLogin')

      cy.login(usuario.email, usuario.password)

      cy.wait('@postLogin', { responseTimeout: 90000 })
        .its('response.statusCode')
        .should('be.oneOf', [200, 201])
      cy.url().should('include', '/home')
    })
  })
})
