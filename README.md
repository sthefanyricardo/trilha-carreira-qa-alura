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

* [ ] **Cypress: automatizando testes E2E - (em andamento)**
* [x] Robot Framework: automatizando testes no padrão BDD

## Sequenciamento Sugerido de Estudos em QA

1. **Carreira QA: processos e automação de testes** *(trilha atual)*
2. Carreira QA: avançando em Cypress e implementando integração contínua
3. Começando em DevOps
4. Integração Contínua e Entrega Contínua

---

## Estrutura do Repositório

```text
trilha-carreira-qa-alura/
├── automacao-robot-framework/           # Testes E2E com Robot Framework + SeleniumLibrary (BDD)
│   ├── tests/
│   │   └── e2e_testes_organo.robot      # Cenários E2E (CT01 a CT10)
│   ├── resource/                        # Keywords BDD, Page Objects, variáveis e utilitários
│   ├── requirements.txt                 # Dependências Python do projeto
│   └── README.md                        # Documentação detalhada da suíte de testes
├── organo/                              # Aplicação React (Organo) usada como alvo dos testes
└── README.md
```

Para detalhes dos cenários automatizados e arquitetura da suíte, consulte [automacao-robot-framework/README.md](automacao-robot-framework/README.md).

---

## Como Executar o Projeto de Automação (Robot Framework + Organo)

### Pré-requisitos

* **Python 3** (com `pip` no `PATH`)
* **Node.js** e **npm**
* **Google Chrome** (ou Edge / Firefox)
* Pacotes Python instalados (`robotframework`, `robotframework-seleniumlibrary` e `robotframework-faker`):

  ```bash
  python -m pip install -r automacao-robot-framework/requirements.txt
  ```

> **Nota sobre WebDrivers:** a partir do **Selenium 4.6+**, o **Selenium Manager** vem embutido na biblioteca e baixa/gerencia automaticamente o driver compatível com o navegador instalado (`chromedriver`, `msedgedriver` ou `geckodriver`), dispensando a instalação manual no `System32`.

### 1. Subir a aplicação Organo

Em um terminal, acesse a pasta `organo`, instale as dependências (na primeira vez) e inicie o servidor local:

```bash
cd organo
npm install
npm start
```

A aplicação ficará disponível em `http://localhost:3000`.

### 2. Executar os testes com Robot Framework

Em outro terminal, acesse a pasta `automacao-robot-framework` e execute os testes:

```bash
cd automacao-robot-framework
robot -d results tests
```

Os relatórios (`log.html`, `report.html`, `output.xml`) e as capturas de tela de evidência (`selenium-screenshot-*.png`) serão gerados na pasta `automacao-robot-framework/results/`.
