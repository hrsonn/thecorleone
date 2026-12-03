 <div align="center">

# THE CORLEONE
### THE CINEMATIC LEGACY

**Uma história. Três filmes. Um legado.**

Uma exposição digital interativa dedicada à trilogia *O Poderoso Chefão*, explorando seus filmes, personagens, bastidores e impacto na história do cinema.

![Flutter](https://img.shields.io/badge/Flutter-Web-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Plataforma-Navegador-1C1C1C)
![Status](https://img.shields.io/badge/Projeto-Acadêmico-C58A2E)

</div>

---

## Sobre o projeto

**THE CORLEONE — The Cinematic Legacy** é um projeto desenvolvido em **Flutter Web** com a proposta de apresentar a trilogia *O Poderoso Chefão* (*The Godfather*) em formato de exposição digital.

A aplicação reúne conteúdo sobre os três filmes, personagens marcantes, o cineasta Francis Ford Coppola, o processo de produção e o legado cultural da obra. Além da experiência de exposição, o projeto inclui uma área de gerenciamento de personagens, permitindo trabalhar conceitos de modelagem de dados, operações CRUD, persistência e relatórios.

A identidade visual é inspirada na atmosfera clássica dos filmes: tons escuros, dourado envelhecido, fotografias cinematográficas e tipografia editorial.

> Este projeto foi desenvolvido como atividade acadêmica de personalização de aplicativo Flutter Web.

## Índice

- [Experiência da aplicação](#experiência-da-aplicação)
- [Funcionalidades](#funcionalidades)
- [Tecnologias](#tecnologias)
- [Identidade visual](#identidade-visual)
- [Organização do projeto](#organização-do-projeto)
- [Como executar](#como-executar)
- [Gerar a versão Web](#gerar-a-versão-web)
- [Verificações e testes](#verificações-e-testes)
- [Equipe](#equipe)
- [Objetivo acadêmico](#objetivo-acadêmico)

---

## Experiência da aplicação

A exposição é organizada em seções que conduzem o visitante pelo universo da trilogia:

| Seção | Conteúdo |
|---|---|
| **Início** | Apresentação da exposição e acesso às áreas principais. |
| **Trilogia** | Visão dos três filmes e sistema de avaliação individual. |
| **Personagens** | Galeria com pesquisa, filtros e acesso às biografias. |
| **O cineasta** | Trajetória e contribuição de Francis Ford Coppola. |
| **Bastidores** | Produção, fotografia, direção, trilha sonora e curiosidades. |
| **Legado** | Premiações, influência cinematográfica e preservação histórica. |
| **Árvore familiar** | Visualização das relações entre integrantes da família Corleone. |

## Funcionalidades

### Exposição cinematográfica

- Navegação entre as seções da exposição.
- Página inicial com apresentação do universo Corleone.
- Conteúdo dedicado aos três filmes da trilogia.
- Galeria de personagens com pesquisa e filtros.
- Biografias e informações sobre o elenco.
- Página dedicada a Francis Ford Coppola.
- Conteúdo sobre produção, bastidores e história do cinema.
- Seção sobre o legado e os reconhecimentos da trilogia.
- Árvore familiar dos personagens Corleone.

### Avaliações e gerenciamento

- Login com validação dos campos do formulário.
- Avaliação dos filmes da trilogia, com armazenamento no navegador.
- Cadastro e consulta de personagens.
- Alteração e exclusão de registros.
- Persistência dos dados após atualizar o navegador.
- Relatório baseado nos registros cadastrados.
- Pesquisa, filtros e indicadores para facilitar a consulta.

> **Nota sobre o login:** a validação do formulário, por si só, não representa autenticação real de usuários. Uma autenticação com contas e senhas exige integração com um serviço próprio ou provedor de autenticação.

---

## Tecnologias

| Tecnologia | Utilização |
|---|---|
| **Flutter** | Construção da interface e da aplicação Web. |
| **Dart** | Linguagem de programação. |
| **Material Design** | Componentes e recursos visuais da interface. |
| **Armazenamento local do navegador** | Persistência dos dados da aplicação, conforme a implementação dos serviços. |

As dependências adicionais do projeto podem ser consultadas no arquivo [`pubspec.yaml`](pubspec.yaml).

## Identidade visual

A interface segue uma linguagem visual cinematográfica e editorial, inspirada na atmosfera de *O Poderoso Chefão*.

| Elemento | Cor | Código |
|---|---|---|
| Fundo principal | Preto carvão | `#1C1C1C` |
| Destaque principal | Dourado âmbar | `#D18A12` |
| Dourado secundário | Bronze | `#C58A2E` |
| Destaque escuro | Bronze profundo | `#9E681B` |
| Superfícies | Carvão | `#252525` |
| Superfícies alternativas | Carvão suave | `#292929` |
| Texto principal | Marfim | `#F2F0EB` |
| Texto secundário | Cinza | `#929292` |
| Bordas | Cinza escuro | `#484848` |

**Diretrizes visuais:** fotografias cinematográficas, títulos clássicos, detalhes dourados usados com moderação, contraste alto e layouts responsivos.

## Organização do projeto

O código é organizado por funcionalidades (*features*), mantendo páginas, modelos e serviços próximos das áreas às quais pertencem.

```text
THE_CORLEONE/
│
├── assets/
│   ├── images/                 # Logos, pôsteres e fotografias
│   └── fonts/                  # Fontes personalizadas
│
├── lib/
│   ├── main.dart               # Ponto de entrada da aplicação
│   ├── core/                   # Constantes, tema e recursos compartilhados
│   └── features/
│       ├── auth/               # Login e acesso à aplicação
│       ├── home/               # Página inicial
│       ├── trilogy/            # Trilogia e avaliações dos filmes
│       ├── characters/         # Galeria e gerenciamento de personagens
│       │   ├── models/         # Modelo de personagem
│       │   ├── services/       # Persistência e operações CRUD
│       │   └── pages/          # Exposição e administração de personagens
│       ├── director/           # Página de Francis Ford Coppola
│       ├── behind_scenes/      # Bastidores e galeria histórica
│       ├── legacy/             # Legado e premiações
│       ├── family_tree/        # Árvore familiar
│       └── reports/            # Relatórios e indicadores
│
├── test/                       # Testes automatizados
├── web/                        # Configuração da aplicação Web
└── pubspec.yaml                # Dependências e configuração do Flutter
```

*A estrutura acima representa a organização planejada do projeto. Os arquivos e pastas efetivamente presentes podem evoluir durante o desenvolvimento.*

---

## Como executar

### Pré-requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado e configurado.
- Dart incluído na instalação do Flutter.
- Navegador atualizado, como Google Chrome, Microsoft Edge ou Brave.
- Editor de código, como [Visual Studio Code](https://code.visualstudio.com/), recomendado.

Verifique a instalação:

```bash
flutter doctor
```

### 1. Clonar o repositório

```bash
git clone <URL_DO_REPOSITORIO>
cd the_corleone
```

Substitua `<URL_DO_REPOSITORIO>` pelo endereço real do repositório.

### 2. Instalar as dependências

```bash
flutter pub get
```

### 3. Executar no navegador

Com o Google Chrome configurado no Flutter:

```bash
flutter run -d chrome
```

Também é possível iniciar o servidor Web do Flutter e abrir o endereço manualmente em outro navegador, como Brave ou Edge:

```bash
flutter run -d web-server --web-port 8081
```

Depois, acesse no navegador:

```text
http://localhost:8081
```

> Se a porta `8081` já estiver ocupada, escolha outra porta disponível, por exemplo `8082`.

---

## Gerar a versão Web

Para compilar a aplicação para publicação:

```bash
flutter build web
```

Os arquivos gerados ficam em:

```text
build/web/
```

Essa pasta contém a versão Web compilada e pode ser publicada em um serviço de hospedagem compatível com aplicações estáticas.

## Verificações e testes

Antes de compartilhar ou apresentar o projeto, execute:

```bash
flutter analyze
flutter test
flutter build web
```

Verifique também manualmente:

- Navegação entre todas as páginas.
- Validação dos formulários.
- Cadastro, consulta, edição e exclusão de personagens.
- Persistência após recarregar o navegador.
- Atualização dos relatórios após mudanças nos registros.
- Exibição correta das imagens e fontes.
- Layout em diferentes larguras de tela.
- Funcionamento dos botões, filtros e avaliações.

---

## Equipe

O projeto **THE CORLEONE — The Cinematic Legacy** foi desenvolvido por:

<div align="center">

<table>
<tr>
<td align="center" width="50%">
<a href="https://github.com/hrsonn">
<img src="https://github.com/hrsonn.png" width="120px" alt="Harrison GitHub Avatar"/>
<br />
<strong>Harrison</strong>
</a>
<br />
<a href="https://github.com/hrsonn">@hrsonn</a>
<br />
<sub>Desenvolvedor</sub>
</td>
<td align="center" width="50%">
<a href="https://github.com/vitorjohnny">
<img src="https://github.com/vitorjohnny.png" width="120px" alt="Vitor GitHub Avatar"/>
<br />
<strong>Vitor</strong>
</a>
<br />
<a href="https://github.com/vitorjohnny">@vitorjohnny</a>
<br />
<sub>Desenvolvedor</sub>
</td>
</tr>
</table>

</div>

## Objetivo acadêmico

O desenvolvimento do THE CORLEONE aplica conhecimentos de Flutter e Dart em uma aplicação acessível pelo navegador. Durante o projeto, são trabalhados:

- Construção de interfaces e navegação entre páginas.
- Personalização de identidade visual e experiência do usuário.
- Organização de código e componentes reutilizáveis.
- Modelagem de dados e associação com formulários.
- Operações de cadastro, consulta, alteração e exclusão (CRUD).
- Persistência de dados no ambiente Web.
- Criação de relatórios, filtros e indicadores.
- Testes e adaptação para diferentes tamanhos de tela.
- Colaboração, documentação e apresentação técnica.

---

<div align="center">

**THE CORLEONE — THE CINEMATIC LEGACY**

*Uma história. Três filmes. Um legado.*

Desenvolvido por [Harrison](https://github.com/hrsonn) e [Vitor](https://github.com/vitorjohnny).

</div>
