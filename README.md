# ⛅ WeatherMan - Real-Time Weather Forecast App

**WeatherMan** is a lightweight, cross-platform mobile application built with the Flutter framework. Designed to provide users with accurate, up-to-the-minute weather forecasts, the application offers a clean and intuitive user interface for checking current climatic conditions, temperature, and local time formatting. 

## ✨ Key Features

* **Real-Time Weather Tracking:** Integrates the `weather` package to reliably fetch and display current meteorological data from external APIs, keeping users informed of live weather changes.
* **Dynamic Time Formatting:** Utilizes the `intl` package to properly format and display localized dates and times alongside the weather data, ensuring a clear and contextual viewing experience.
* **Responsive UI Design:** Built with Flutter's Material Design components to provide a fluid, aesthetically pleasing dashboard (`Homepage.dart`) that adapts seamlessly to different screen sizes.
* **Centralized Configuration:** Employs a dedicated `consts.dart` file to securely manage environment variables, API keys, and application-wide stylistic constants.

## 🏗️ System Architecture

* **Frontend Framework:** Fully developed in Flutter, allowing the application to be deployed across mobile (Android & iOS), desktop (Windows, macOS, Linux), and the web from a single codebase.
* **State & Asynchronous Logic:** Utilizes native Dart streams (`dart:async`) and stateful widgets within the main UI layer to handle asynchronous data fetching and real-time screen updates without stutter.

## 🛠️ Tech Stack

* **Framework:** Flutter & Dart
* **Data Formatting:** `intl` (Internationalization)
* **Weather API Integration:** `weather` package

## 🚀 Getting Started

### Prerequisites
* Flutter SDK (Latest stable version)
* Dart SDK
* An active Weather API key (e.g., OpenWeatherMap)

### Installation & Execution

1.  **Clone the repository:**
    ```bash
    git clone [https://github.com/ajee139/weatherman.git](https://github.com/ajee139/weatherman.git)
    cd weatherman
    ```

2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Configure API Keys:**
    Open the `lib/consts.dart` file and insert your active weather API key where specified.

4.  **Run the application:**
    Connect a physical device or launch a simulator/emulator, then run:
    ```bash
    flutter run
    ```

---
## 👨‍💻 About the Developer
Engineered by **Ajijolaoluwa Adesoji**, Full-Stack & AI Engineer. This project demonstrates foundational skills in Flutter mobile app architecture, REST API consumption, and asynchronous UI state management to deliver a practical daily utility.
