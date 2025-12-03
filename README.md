# Guia do Multiverso

![Guia do Multiverso Banner](assets/images/readme_banner.png)

![Flutter](https://img.shields.io/badge/Flutter-3.38.3-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0.0-0175C2?logo=dart)
![Architecture](https://img.shields.io/badge/Architecture-MVVM-orange)
![Android](https://img.shields.io/badge/Platform-Android-3DDC84?logo=android)
![iOS](https://img.shields.io/badge/Platform-iOS-000000?logo=apple)
![Web](https://img.shields.io/badge/Platform-Web-4285F4?logo=google-chrome)

Bem-vindo ao **Guia do Multiverso**, sua enciclopédia interdimensional portátil. Este aplicativo fornece uma interface moderna e fluida para explorar personagens, localizações e episódios do universo de Rick and Morty.

## 🏗 Arquitetura e Decisões Técnicas

O projeto foi estruturado seguindo os princípios da arquitetura **MVVM (Model-View-ViewModel)**, priorizando a separação de responsabilidades e a escalabilidade.

### Arquitetura: MVVM
Adotamos o padrão MVVM para desacoplar a lógica de negócios da interface do usuário.
-   **Model**: Camada de dados e regras de negócio (ex: `Character`, `CharacterRepository`).
-   **View**: Camada de apresentação, responsável apenas por renderizar o estado atual.
-   **ViewModel**: Intermediário que gerencia o estado da UI e processa as interações do usuário (ex: `CharacterViewModel`).

Essa abordagem facilita a manutenção e permite testar a lógica da aplicação (ViewModels) isoladamente, sem dependência do framework de UI.

### Gerenciamento de Estado: Native ChangeNotifier
Para o gerenciamento de estado, optamos pela solução nativa **ChangeNotifier**.

**Por que essa escolha?**
Dada a complexidade e o escopo atual da aplicação, o `ChangeNotifier` oferece o equilíbrio ideal entre simplicidade e reatividade. Ele evita o *boilerplate* excessivo de bibliotecas mais robustas (como BLoC ou Redux) enquanto fornece um mecanismo eficiente para notificar a UI sobre mudanças de estado, mantendo a árvore de dependências leve e o código legível.

## 🚀 Instruções de Execução

Siga os passos abaixo para configurar e rodar o projeto em seu ambiente local.

### Pré-requisitos
Certifique-se de ter o [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado e configurado corretamente.

### Passos para Rodar

1.  **Instale as dependências**:
    Baixe todos os pacotes necessários listados no `pubspec.yaml`.
    ```bash
    flutter pub get
    ```

2.  **Execute o aplicativo**:
    O projeto suporta **Android**, **iOS** e **Web**. Inicie o app no emulador ou dispositivo de sua escolha:
    ```bash
    # Para rodar no dispositivo padrão
    flutter run

    # Para rodar especificamente no Chrome
    flutter run -d chrome
    ```

### 🧪 Testes

Para validar a integridade da aplicação e executar a suíte de testes unitários:

```bash
flutter test
```

---
*Desenvolvido com dedicação para exploradores do multiverso.*
