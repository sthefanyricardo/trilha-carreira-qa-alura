# Funcionalidade: Login no site Adopet

## Cenário: Realizar login no site com sucesso

### Passos

Na página inicial "<https://adopet-frontend-cypress.vercel.app/>" o usuario clica no botão "Fazer login".
Na página de cadastro "<https://adopet-frontend-cypress.vercel.app/login>", o usuario encontra um formulario de Login. O formulario possue os campos de "E-mail", "Senha" e o botão "Entrar". Na mesma tela ainda temos o link "Esqueci minha senha" e o link "Faça seu cadastro".
O usuário deve conseguir preencher o campo "E-mail" com um endereço de e-mail válido.
O usuário deve conseguir preencher o campo "Senha" com uma senha válida.
O usuário deve conseguir clicar no botão "Entrar".

### Resultados Esperados

O sistema processa as informações fornecidas.

### Regra de Negócio

Os campos "E-mail" e "Senha" são de preenchimento obrigatorio.
As mensagens de erros "É necessário informar um endereço de email" e "Insira sua senha", aparecem quando o formulario não é preenchido e o clique no botão "Entrar" é realizado.
O campo "E-mail" nesse formulario, possui a verificação "Por favor, verifique o email digitado".
Quando informamos uma senha incorretoa a mensagem de erro "Falha no login. Consulte suas credenciais." é retornada.
Ainda não foi implementada a funcionalidade do "Esqueci minha senha".
Quando clicamos no link "Faça seu cadastro", somos redirecionados para a tela de Cadastro "<https://adopet-frontend-cypress.vercel.app/cadastro>".
Ao preencher os campos "" e "" e clicar no botão "", somos redirecionados para a página Home "<https://adopet-frontend-cypress.vercel.app/home>".
