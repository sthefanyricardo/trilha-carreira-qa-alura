# Funcionalidade: Cadastro no site Adopet

## Cenário: Realizar um cadastro no site com sucesso

### Passos

Na página inicial "<https://adopet-frontend-cypress.vercel.app/>" o usuario clica no botão "Cadastrar".
Na página de cadastro "<https://adopet-frontend-cypress.vercel.app/cadastro>", o usuario encontra um formulario de cadastro.  O formulario possue os campos de "Nome", "E-mail", "Senha", "Confirmação de Senha" e o botão "Cadastrar".
O usuário deve conseguir preencher o campo "Nome".
O usuário deve conseguir preencher o campo "E-mail" com um endereço de e-mail válido.
O usuário deve conseguir preencher o campo "Senha" com uma senha válida.
O usuário deve conseguir preencher o campo "Confirmação de Senha", com a mesma senha inserida no campo "Senha" (passo anterior).
O usuário deve conseguir clicar no botão "Cadastrar".

### Resultados Esperados

O sistema processa as informações fornecidas.

### Regra de Negócio

E-mail e senha são campos obrigatórios para o cadastro.
A senha deve conter pelo menos uma letra maiúscula, um número e ter entre 6 e 15 caracteres
As senhas de preenchimento dos campos "Senha" e "Confirmação de Senha" devem ser iguais, mensagens de erros retornadas:
Sem o preenchimento do campo "Confirmação de Senha": Repita a senha criada acima.
Com o preenchimento da senha diferente no campo "Confirmação de Senha": As senhas não batem.
Os campos "Senha" e "Confirmação de Senha" são do tipo password, ou seja, a senha é mascarada pelo caracter "*", mas tem o botão de visualização da senha também disponivel.
Os campos "E-mail", "Senha" e "Confirmação de Senha", são de preenchimento obrigatorios.
Há validações no campo "E-mail", como por exemplo na digitação de valores inválidos e/ou de valores incorretos como a falto do "@" ou ".com", com o aparecimento da mensagem: "Por favor, verifique o email digitado".
O campo "Nome" é requerido o preenchimento, porém aceita valores como "um espaço" e até invalidos como caracteres especiais.
