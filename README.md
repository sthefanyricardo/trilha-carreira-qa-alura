# Carreira QA: Processos e Automação de Testes — Alura

Repositório dedicado aos estudos, práticas e projetos desenvolvidos ao longo da trilha **[Carreira QA: processos e automação de testes](https://cursos.alura.com.br/app/learning-guide/alura/carreira-tester-qa)** da Alura.

## Sobre a Trilha

* **Plataforma:** Alura (Categoria Back-End)
* **Carga horária estimada:** 46h
* **Total de cursos:** 6 cursos

A formação cobre desde os fundamentos teóricos de Garantia de Qualidade (*Quality Assurance*) e práticas de *Agile Testing* até a automação de testes ponta a ponta (E2E) com **Cypress** e **Robot Framework** no padrão **BDD**.

## Conteúdo da Formação

### 01. Adquirindo conhecimento teórico do que é ser QA

* [ ] Quality Assurance: plano de testes e gestão de bugs

### 02. Adquirindo a base para começar a automatizar testes

* [ ] Lógica de programação: mergulhe em programação com JavaScript
* [ ] Git e GitHub: compartilhando e colaborando em projetos

### 03. Agile testing: a pessoa QA e a agilidade

* [ ] Equipes ágeis: organizando os papéis em uma equipe

### 04. Mão no código e automação nos testes

* [ ] **[Cypress: automatizando testes E2E](https://cursos.alura.com.br/app/course/cypress-automatizando-testes-e2e) — (em andamento)**
* [x] [Robot Framework: automatizando testes no padrão BDD](https://cursos.alura.com.br/app/course/robot-framework-testes-padrao-bdd) — ([Certificado](https://cursos.alura.com.br/certificate/8fed25eb-8575-4c81-90de-3ff687489efd))

## Sequenciamento Sugerido de Estudos em QA

1. **Carreira QA: processos e automação de testes** *(trilha atual)*
2. Carreira QA: avançando em Cypress e implementando integração contínua
3. Começando em DevOps
4. Integração Contínua e Entrega Contínua

---

## Estrutura do Repositório

```text
trilha-carreira-qa-alura/
├── automacao-cypress/                   # Testes E2E com Cypress (em andamento)
│   ├── .gitignore
│   └── README.md                        # Documentação do projeto Cypress
├── automacao-robot-framework/           # Testes E2E com Robot Framework + SeleniumLibrary (BDD)
│   ├── tests/
│   │   └── e2e_testes_organo.robot      # Cenários E2E (CT01 a CT10)
│   ├── resource/                        # Keywords BDD, Page Objects, variáveis e utilitários
│   ├── requirements.txt                 # Dependências Python do projeto
│   └── README.md                        # Documentação detalhada da suíte de testes
├── organo/                              # Aplicação React (Organo) usada como alvo dos testes
└── README.md
```

Para detalhes de cada projeto de automação, consulte:

* [automacao-robot-framework/README.md](automacao-robot-framework/README.md)
* [automacao-cypress/README.md](automacao-cypress/README.md)

---
