# Veracity UZ (tekshir-ai.uz)

**Veracity UZ** is a robust, cross-platform Flutter application designed to provide real-time automated fact-checking and claim verification. Built to support academic research in natural language processing and misinformation detection, the application interfaces directly with an AI-driven verification backend (`tekshir-ai.uz`) to analyze text claims and determine their veracity.

## 📱 Features

- **Real-Time Claim Verification:** Submit text claims and receive immediate feedback on their veracity.
- **AI-Powered Analysis:** Integrates seamlessly with the backend REST API (`/api/verify`) to process complex linguistic patterns.
- **Cross-Platform Compatibility:** Built with Flutter, supporting Android, iOS, and Web deployment.
- **Modern User Interface:** Utilizes Google Fonts (`Inter`, `Outfit`) and dynamic theme switching (Dark/Light mode) for an elegant, accessible user experience.
- **Local History & Caching:** Leverages `shared_preferences` to maintain a local history of verified claims for quick reference.
- **State Management:** Implements the BLoC (Business Logic Component) pattern via `flutter_bloc` for scalable and predictable state management.

## 🏗️ Architecture

The app follows a clean architecture pattern to ensure maintainability and testability:
- **Views (`lib/views/`):** Contains the UI layers (e.g., `HomeView`, `ResultView`, `SettingsView`).
- **Cubits (`lib/cubits/`):** Manages application state and business logic using the BLoC pattern (e.g., `VerifyCubit`).
- **Services (`lib/services/`):** Handles external communications and data persistence.
  - `ApiService`: Manages HTTPS communication with the verification backend.
  - `HistoryService`: Manages local storage of past verifications.
- **Models (`lib/models/`):** Strongly typed data models representing API responses (e.g., `ClaimResult`).

## 🛠️ Technology Stack

- **Framework:** [Flutter](https://flutter.dev/) (SDK ^3.10.1)
- **Language:** Dart
- **State Management:** `flutter_bloc`
- **Networking:** `http`
- **Storage:** `shared_preferences`
- **UI Components:** `google_fonts`, `cupertino_icons`, `shimmer`

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (v3.10.1 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- A working internet connection to access the backend API

### Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd veracity_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the application:**
   ```bash
   flutter run
   ```

## 🤖 Testing & Downloads

If you'd like to test the verification models without setting up the full local environment, you have two convenient options:

- **Telegram Bot:** We provide a fully functional Telegram Bot interface for quick testing and on-the-go claim verification. You can interact with it directly at [@TekshirAIBot](https://t.me/TekshirAIBot).
- **Mobile Application (Bonus):** As an added bonus, a pre-compiled Android APK of this mobile application is available for direct installation. Please check the 'Releases' section of this repository or the project's supplementary materials to download the APK.

## 🧪 Academic Context & Research Purpose

This application serves as the mobile interface for a larger academic research project focusing on automated misinformation detection, specifically tailored for the Uzbek linguistic context (though extensible to others). It acts as a data collection and user interaction node to test the efficacy of the `tekshir-ai` backend models in real-world scenarios.

Researchers analyzing this repository should note that the client is intentionally kept lightweight, delegating heavy NLP processing and model inference to the server. This ensures that the mobile application remains performant and battery-efficient.

## 🤝 Contributing

Contributions to improve the UI/UX, add multi-language support, or enhance offline capabilities are welcome. Please ensure that all pull requests align with the existing BLoC architecture and pass all linting rules defined in `analysis_options.yaml`.

