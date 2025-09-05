# Projeto Flutter - NASA APOD com Firebase

## Visão Geral

O objetivo deste projeto é criar uma aplicação Flutter que exibe a "Imagem Astronômica do Dia" (APOD) da NASA. A aplicação permitirá aos usuários visualizar a imagem do dia, seu título e descrição, além de salvar suas imagens favoritas no Firebase Firestore.

## Funcionalidades Implementadas

*   **Visualização da Imagem do Dia:** A tela inicial exibirá a imagem APOD mais recente.
*   **Detalhes da Imagem:** Título e descrição da imagem serão exibidos.
*   **Salvar Favoritos:** Um botão permitirá que o usuário salve a imagem atual no Firebase Firestore.
*   **Lista de Favoritos:** Uma segunda tela listará todas as imagens que foram favoritadas.
*   **Arquitetura Limpa:** O projeto seguirá uma arquitetura dividida em camadas: `domain`, `data`, e `presentation`.
*   **Gerenciamento de Estado:** Utilização do pacote `provider` para um gerenciamento de estado simples e reativo.

## Plano de Execução (Sessão Atual)

1.  **Estrutura de Diretórios:** Criar a estrutura de pastas para a arquitetura limpa (`domain`, `data`, `presentation`).
2.  **Adicionar Dependências:** Instalar os pacotes necessários: `http` (para chamadas de API), `provider` (para gerenciamento de estado), `cloud_firestore` (para o banco de dados) e `intl` (para formatação de data).
3.  **Camada de Domínio (`domain`):**
    *   Definir a entidade `Apod` com os atributos necessários.
    *   Criar o contrato (interface) do `ApodRepository`.
4.  **Camada de Dados (`data`):**
    *   Implementar o `ApodRepository`.
    *   Criar o `NasaDataSource` para buscar dados da API da NASA.
    *   Criar o `FirebaseDataSource` para interagir com o Firestore.
    *   Criar o `ApodModel` que estende a entidade do domínio e lida com a serialização de dados (JSON).
5.  **Camada de Apresentação (`presentation`):**
    *   Configurar o `ApodProvider` com `ChangeNotifier` para gerenciar o estado da aplicação.
    *   Desenvolver a `HomeScreen` para exibir a imagem do dia.
    *   Desenvolver a `FavoritesScreen` para listar as imagens favoritas.
6.  **Configuração Principal (`main.dart`):**
    *   Inicializar o Firebase.
    *   Configurar o `ChangeNotifierProvider`.
    *   Definir as rotas da aplicação.
7.  **Instruções Finais:** Fornecer um guia passo a passo sobre como executar e usar o projeto.

