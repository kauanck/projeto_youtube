# 📺 Projeto YouTube

Aplicativo desenvolvido em **Flutter e Dart** que utiliza a YouTube Data API v3 para consultar e reproduzir vídeos de um canal do YouTube.

O projeto foi desenvolvido com o objetivo de praticar desenvolvimento mobile, consumo de APIs REST, manipulação de JSON e construção de interfaces com Flutter.

## 🚀 Funcionalidades

- Listagem de vídeos de um canal do YouTube.
- Pesquisa de vídeos pelo título.
- Sugestões de pesquisa.
- Reprodução de vídeos utilizando um player integrado.
- Carregamento de dados através de requisições HTTP.
- Conversão de respostas JSON em objetos Dart.

> **Observação:** a pesquisa atual filtra localmente os últimos 20 vídeos carregados do canal, não realiza uma busca global no YouTube.

## 🛠️ Tecnologias utilizadas

- Flutter
- Dart
- YouTube Data API v3
- HTTP
- JSON
- youtube_player_flutter

## ⚙️ Configuração do projeto

### 1. Pré-requisitos

- Flutter SDK instalado.
- Dart SDK.
- Visual Studio Code ou outra IDE compatível.
- Chave de API do Google Cloud com a YouTube Data API v3 habilitada.

### 2. Clonar o repositório

```bash
git clone https://github.com/Chaveboyy/projeto_youtube.git
```

Entre na pasta:

```bash
cd projeto_youtube
```

### 3. Instalar as dependências

```bash
flutter pub get
```

### 4. Configurar a chave da API

Crie um arquivo chamado `secrets.dart` dentro da pasta `lib`:

```dart
const CHAVE_YOUTUBE_API = "SUA_CHAVE_AQUI";
```

O arquivo `secrets.dart` está incluído no `.gitignore` para evitar que a chave seja enviada ao GitHub.

**Importante:** nunca publique sua chave de API em repositórios públicos.

### 5. Executar o aplicativo

```bash
flutter run
```

## 📚 Objetivo de aprendizagem

Este projeto faz parte dos meus estudos em Análise e Desenvolvimento de Sistemas e tem como objetivo desenvolver conhecimentos práticos em Flutter, Dart, consumo de APIs e desenvolvimento de aplicações mobile.

---

**Desenvolvido durante meus estudos de Flutter e Dart.**