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
- `log.html` — detalhes dos passos executados
- `output.xml` — resultados em formato XML

Abra `report.html` ou `log.html` no navegador para consultar a execução. A pasta `results` é ignorada pelo Git.

## Cenário automatizado

- Acessa o Organo, preenche nome, cargo e imagem, seleciona o time Programação, envia o formulário e verifica se um card de colaborador está visível.

O cenário usa passos em estilo BDD, definidos como keywords em `resource/kws/primeiro_teste.resource`. Os localizadores dos campos e das opções de time, assim como os dados de teste, ficam em `resource/utils/variables/variaveis_primeiro_teste.resource`. O navegador é fechado ao final do teste.

## Estrutura

```text
automacao-robot-framework/
├── tests/
│   └── primeiro_teste.robot             # Casos de teste e setup/teardown
├── resource/
│   ├── common/                          # Imports compartilhados
│   ├── kws/
│   │   └── primeiro_teste.resource      # Fluxos da aplicação Organo
│   └── utils/
│       ├── kws_shared/                  # Navegador, validações e encerramento
│       └── variables/                   # URL, navegador e dados de teste
└── results/                             # Relatórios e arquivos gerados
```

As variáveis do navegador, da URL e dos dados usados pelo formulário estão em `resource/utils/variables/variaveis_primeiro_teste.resource`.
