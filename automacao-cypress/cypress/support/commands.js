import cadastroPage from './pages/cadastro.page'
import loginPage from './pages/login.page'

const API_URL = 'https://adopet-api-i8qu.onrender.com'

Cypress.Commands.add('cadastrar', (nome, email, senha, confirmacaoSenha = senha) => {
  cadastroPage.cadastrar({ nome, email, senha, confirmacaoSenha })
})

Cypress.Commands.add('login', (email, senha) => {
  loginPage.fazerLogin({ email, senha })
})

Cypress.Commands.add('registrarUsuarioViaApi', (usuario) => {
  return cy.request({
    method: 'POST',
    url: `${API_URL}/adotante/register`,
    body: usuario,
    timeout: 30000,
  })
})
