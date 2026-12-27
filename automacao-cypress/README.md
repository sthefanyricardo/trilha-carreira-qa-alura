# Automação de testes E2E com Cypress

Projeto desenvolvido durante o curso **[Cypress: automatizando testes E2E](https://cursos.alura.com.br/app/course/cypress-automatizando-testes-e2e)**, da trilha **Carreira QA: processos e automação de testes** da Alura.

## Sobre o Curso

* **Plataforma:** Alura (Categoria Back-End)
* **Carga horária estimada:** 8h
* **Aplicação alvo:** AdoPet
  * **Front-End:** [adopet-frontend-cypress.vercel.app](https://adopet-frontend-cypress.vercel.app)
  * **Back-End (API):** [adopet-api-i8qu.onrender.com/adotante/](https://adopet-api-i8qu.onrender.com/adotante/)

### Tópicos abordados

1. **Criando testes com Cypress:** configuração do projeto, primeiro teste E2E e localização de elementos no Adopet.
2. **Automatizando cenários de testes:** caminhos feliz e triste (cadastro e login), seletores, atributos, `get` e `contains`.
3. **Gerando documentação e comandos para testes:** execução em modo *headless*, relatórios com Mochawesome, Cypress Cloud e comandos personalizados.
4. **Usando fixtures e stubs em testes:** dublês de teste (*mocks* e *stubs*), testes em API REST e massa de dados com *fixtures*.
5. **Aplicando boas práticas com Cypress:** prevenção de *flaky tests*, Page Objects, proteção de dados sensíveis e projeto final.

## Pré-requisitos

* **Node.js** e **npm** instalados
* Navegador suportado (Electron integrado ao Cypress, Google Chrome, Microsoft Edge ou Firefox)

## Configuração Inicial

Dentro da pasta `automacao-cypress`:

```powershell
cd automacao-cypress
npm init -y
npm install cypress --save-dev
```

## Como Executar

* **Modo interativo (interface gráfica do Cypress):**

  ```powershell
  npx cypress open
  ```

* **Modo headless (linha de comando):**

  ```powershell
  npx cypress run
  ```

## Estrutura

```text
automacao-cypress/
├── .gitignore
└── README.md
```

> **Nota:** A estrutura será atualizada conforme a criação das specs, comandos personalizados, fixtures e relatórios ao longo das aulas.
