# 📰 Flutter News App

A responsive Flutter news application built with **BLoC/Cubit state management** and integrated
with [NewsAPI](https://newsapi.org/).  
The app allows users to browse the latest articles, filter by categories, search, view article
details and open the original article in the browser.

---

## 📽️ Demo Video

Watch the demo on Google Drive: [Demo Video Link](https://drive.google.com/file/d/1QP9JFN3ajwTDsn1aab7esIMUxTQW9HTi/view?usp=sharing)

---

## 📱 Screenshots

| Home                          | Categories                                | Article Details                             |
|-------------------------------|-------------------------------------------|---------------------------------------------|
| ![Home](screenshots/home.jpg) | ![Categories](screenshots/categories.jpg) | ![Details](screenshots/article_details.jpg) |


---

## 🚀 Features

- Responsive UI.
- Browse latest articles.
- Pull-to-refresh functionality.
- Category filtering (horizontal list of category chips).
- Search bar for finding articles.
- Article details screen.
- Open original article in the browser.
- **Flexible API Key setup** (edit inside app or via code).
- Release APK already available in project root.

---

## 🛠️ Tech Stack

- **Flutter (Dart)**
- **BLoC / Cubit** for state management
- **Responsive UI**
- **Dio** for API calls
- **url_launcher** for opening articles in browser

---

## 🔑 API Key Setup

The application requires a valid **News API key** to fetch articles.  
By default, the project already includes one API key.
There are two ways to set or change your API key:

### 1. Default API Key

- You’ll find the default key defined in
  ```bash
  lib/core/app_constants.dart
  ``` 

  ```bash
  class AppConstants {
  static const String apiKey = "API_KEY_HERE";
  }
   ```

- This key is automatically used when you first run the app.

### 2.Editing the API Key from Inside the App

- The app provides an in-app editor for the API key.

- Open the drawer menu → select "Change API Key".

- Enter your new key,click "Save", return to the home, pull to refresh and the app will start using
  it immediately.

This dual approach allows developers and end-users to easily manage API keys without rebuilding the
app.

---

## 🚀 Running the Project

1. **Clone this repository**:
   ```bash
   git clone https://github.com/AhmedEsam513/news_app.git
    ```
2. **Navigate to the project directory**:
    ```bash
    cd news_app
   ```
3. **Install the dependencies**:
    ```bash
    flutter pub get
    ```
4. **Launch the app**:
    ```bash
    flutter run
   ```

## 📦 Building Release APK

- A prebuilt release APK is already available at the root of the project:
   ```
  /news_app-release.apk
  ```

- To build a new release APK:

    ```bash
    flutter build apk --release
    ```
- The generated file will be located at:
    ```bash
    build/app/outputs/flutter-apk/app-release.apk
    ```

---

## 📝 Notes

- Ensure you have internet access when running the app (it fetches live data).

- If API requests fail in release mode, verify the **API key** is valid and internet permission is
  added in `AndroidManifest.xml`.