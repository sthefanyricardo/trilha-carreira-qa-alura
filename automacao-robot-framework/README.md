# Automação de testes com Robot Framework

Testes end-to-end da aplicação [Organo](../organo), desenvolvidos durante a trilha **Carreira QA: processos e automação de testes**, da Alura. A suíte utiliza Robot Framework e SeleniumLibrary para abrir a aplicação no navegador e interagir com o formulário de cadastro de colaboradores.

## Pré-requisitos

- Python 3 e `pip`
- Node.js e `npm`
- Google Chrome instalado
- Dependências Python. Na raiz do repositório, instale-as com:

  ```powershell
  python -m pip install -r .\automacao-robot-framework\requirements.txt
  ```

O Selenium Manager, incluído nas versões atuais do Selenium, gerencia o driver do navegador automaticamente.

## Como executar

### 1. Inicie o Organo

Abra um terminal na raiz do repositório e execute:

```powershell
cd organo
npm install
npm start
```

A aplicação ficará disponível em `http://localhost:3000`. Mantenha esse terminal aberto.

### 2. Execute os testes

Em outro terminal, a partir da raiz do repositório:

```powershell
cd automacao-robot-framework
robot -d .\results tests
```

O Robot Framework executa os testes encontrados em `tests` e grava os relatórios em `results`:

- `report.html` — resumo da execução
- `log.html` — detalhes dos passos executados e evidências embutidas
- `output.xml` — resultados em formato XML
- `selenium-screenshot-*.png` — capturas de tela geradas durante a execução

Abra `report.html` ou `log.html` no navegador para consultar a execução. A pasta `results` é ignorada pelo Git.

## Cenários automatizados

- **CT01 - Acessar a aplicação Organo:** verifica se a página inicial e o formulário foram carregados.
- **CT02 - Acessar a aplicação Organo e preencher o formulário com sucesso:** preenche nome, cargo e imagem, seleciona o time Programação, envia os dados e verifica se o card aparece na seção do time esperado.
- **CT03 - Acessar a aplicação Organo e não preencher os campos obrigatórios do formulário:** envia o formulário vazio e verifica as mensagens de obrigatoriedade para nome, cargo e time.
- **CT04 - Acessar a aplicação Organo e preencher somente os campos obrigatórios do formulário:** preenche nome e cargo, seleciona o time Programação, deixa a imagem vazia e verifica se o card é criado na seção do time esperado.
- **CT05 - Acessar a aplicação Organo sem preencher o campo nome no formulário:** deixa nome vazio e verifica a mensagem de erro correspondente.
- **CT06 - Acessar a aplicação Organo sem preencher o campo cargo no formulário:** deixa cargo vazio e verifica a mensagem de erro correspondente.
- **CT07 - Acessar a aplicação Organo sem selecionar o campo time no formulário:** não seleciona um time e verifica a mensagem de erro correspondente.
- **CT08 - Acessar a aplicação Organo e criar mais de um card no time Programação com sucesso:** gera nome, cargo e imagem fictícios com a FakerLibrary em locale brasileiro, envia o formulário três vezes e verifica se os cards aparecem na seção do time Programação.
- **CT09 - Acessar a aplicação Organo e criar mais de um card no time Front-End com sucesso:** envia o formulário duas vezes com dados fictícios e verifica se os cards aparecem na seção Front-End.
- **CT10 - Acessar a aplicação Organo e criar um card para todos os times com sucesso:** percorre os times disponíveis, cria um card em cada um com dados fictícios e verifica a quantidade por seção.

Os passos em estilo BDD são definidos como keywords em `resource/kws/e2e_testes_organo.resource` e organizados por caso em `tests/e2e_testes_organo.robot`. O preenchimento dos campos de texto é centralizado em uma keyword reutilizável que recebe nome, cargo e imagem; a seleção de times usa um template de locator formatado com o rótulo informado. A lista de times disponíveis fica em `resource/page_objects/organo_main.resource`. A FakerLibrary é configurada com `locale=pt_BR` em `resource/common/libraries.resource` e fornece os dados fictícios para os cenários de criação repetida. A configuração de navegador e os dados fixos de teste ficam em `resource/utils/variables/variaveis_primeiro_teste.resource`; os localizadores dos campos e botão também ficam no Page Object. O setup abre a aplicação com a janela maximizada (`Maximize Browser Window`) e o teardown fecha o navegador para cada teste. As evidências de tela (`Capture Page Screenshot`) são capturadas após a validação do carregamento inicial da página e em todas as validações `Então...`, com rolagem automática até o elemento validado (`Scroll Element Into View`).

## Estrutura

```text
automacao-robot-framework/
├── tests/
│   └── e2e_testes_organo.robot          # Cenários E2E e setup/teardown
├── resource/
│   ├── common/                          # Imports compartilhados
│   ├── kws/
│   │   └── e2e_testes_organo.resource   # Fluxos da aplicação Organo
│   ├── page_objects/
│   │   └── organo_main.resource         # Localizadores dos elementos da página
│   └── utils/
│       ├── kws_shared/                  # Navegador, validações e encerramento
│       └── variables/                   # URL, navegador e dados de teste
├── results/                             # Relatórios e evidências geradas
├── requirements.txt                     # Dependências Python da suíte
└── README.md                            # Documentação do projeto de automação
```

## Certificado

- **Curso:** [Robot Framework: automatizando testes no padrão BDD — Alura](https://cursos.alura.com.br/user/sthefany-ricardo/course/robot-framework-testes-padrao-bdd/certificate)
- **Carga horária:** 8 horas
- **Concluído em:** 26 de dezembro de 2026
- **Validação oficial:** [Certificado Alura](https://cursos.alura.com.br/certificate/8fed25eb-8575-4c81-90de-3ff687489efd)
