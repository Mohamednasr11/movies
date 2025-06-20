[again - Copy.pdf](https://github.com/user-attachments/files/20841188/again.-.Copy.pdf

# 🎬 Movie App

A beautifully structured **Flutter Movie App** built using **Clean Architecture**, leveraging **TMDb API** to show trending movies, their details, and recommendations.

This project uses **Bloc**, **Repository pattern**, and **feature-based architecture** for maintainability, scalability, and testability.

---

## 📽️ Description

This app fetches trending movies and displays their info such as posters, overviews, ratings, release dates, and more.  
It follows the **Clean Architecture** approach, separating the code into **data**, **domain**, and **presentation** layers for better modularity and readability.

---

## 🚀 Features

- 🔥 Trending Movies Page
- 📄 Movie Details Page
- 🎞️ Movie Recommendations Slider
- 🧱 Fully structured Clean Architecture
- 📦 Bloc/Cubit for state management
- 🌐 TMDb API integration
- 🖼️ Cached image loading
- 💨 Smooth animations using `animate_do`
- 🎯 Separation of concerns (features, core logic, services)
- 🧪 Ready for unit testing

---

## 🗂️ Project Structure


---

## 📦 Dependencies

| Package                | Purpose                             |
|------------------------|--------------------------------------|
| `flutter_bloc`         | State management                    |
| `cached_network_image` | Load and cache images               |
| `http`                 | Handle API requests                 |
| `equatable`            | Clean comparisons                   |
| `animate_do`           | Animations                          |
| `google_fonts`         | Typography styling                  |
| `flutter_svg`          | SVG asset rendering (if used)

---

## 🌐 API

This app uses [TMDb API](https://www.themoviedb.org/documentation/api)  
You’ll need to create a free account and use your API key in your config:

```dart
const String apiKey = 'YOUR_TMDB_API_KEY';

