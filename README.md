# Rick & Morty Flutter App

![Made with Flutter](https://img.shields.io/badge/Made%20with-Flutter-1C86D3.svg)

Este é um aplicativo móvel desenvolvido em Flutter como atividade para a disciplina de **Programação para dispositivos moveis** no curso de Análise e Desenvolvimento de Sistemas. O objetivo principal foi praticar o consumo de uma API pública, implementar uma arquitetura de software limpa e criar uma interface de usuário reativa e moderna.

## O app possui:

- [x] **Splash Screen** com logo personalizada.
- [x] **Consumo da API Pública** [The Rick and Morty API](https://rickandmortyapi.com/).
- [x] **Lista Paginada** com scroll infinito para carregar mais personagens.
- [x] **Busca Remota** para filtrar personagens por nome.
- [x] **Tela de Detalhes** ao clicar em um item da lista, com animação de transição (Hero).
- [x] **Indicadores de Carregamento** (Loading) e tratamento de estado.
- [x] **Tratamento de Erros** com mensagem amigável e botão para tentar novamente.
- [x] **Tema Claro/Escuro (Light/Dark Mode)** com botão para alternância.
- [x] **Gerência de Estado** utilizando o pacote `Provider`.
- [x] **Estrutura de Pastas** organizada e simplificada.

## Tecnologias Utilizadas

* **Flutter**: Framework para desenvolvimento de aplicações multiplataforma.
* **Dart**: Linguagem de programação base do Flutter.
* **Provider**: Para gerenciamento de estado de forma simples e reativa.
* **Dio**: Cliente HTTP poderoso para realizar as chamadas à API.
* **Google Fonts**: Para customização das fontes do aplicativo.

## Como Executar o Projeto

Para rodar este projeto localmente, siga os passos abaixo:

### Pré-requisitos
- Ter o [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado.
- Um emulador Android/iOS ou um dispositivo físico conectado.

### Passos

1.  **Clone o repositório:**
    ```bash
    git clone [https://github.com/seu-usuario/seu-repositorio.git](https://github.com/seu-usuario/seu-repositorio.git)
    ```

2.  **Navegue até o diretório do projeto:**
    ```bash
    cd seu-repositorio
    ```

3.  **Instale as dependências:**
    ```bash
    flutter pub get
    ```

4.  **Execute o aplicativo:**
    ```bash
    flutter run
    ```

## Estrutura de Pastas

O projeto utiliza uma estrutura de pastas simplificada para facilitar a manutenção e escalabilidade:

```
lib/
├── core/             # Arquivos centrais (serviço de API, temas)
├── models/           # Modelos de dados (ex: Character)
├── providers/        # Lógica de negócio e gerenciamento de estado
├── screens/          # As telas da aplicação
├── widgets/          # Widgets reutilizáveis (cards, barra de busca)
└── main.dart         # Ponto de entrada da aplicação
```


---

Feito com ❤️ por **[Seu Nome]**
