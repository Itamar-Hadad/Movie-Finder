# 🎬 Movie Finder (iOS) – In Development

## 📌 Overview  
Movie Finder is an iOS app built with SwiftUI that presents curated movie and TV lists (Trending, Top Rated, Upcoming), and automatically fetches and plays a matching YouTube trailer for each title inside the app.

🚧 This project is currently under active development, including a major upcoming feature:  
An AI-powered recommendation agent that personalizes movie suggestions and shows where to watch them (Netflix, Disney+, etc.).

---

## 🚀 Current Features  

### 🏠 Home Tab  
- Random “hero” featured title  
- Horizontal lists:
  - Trending Movies  
  - Trending TV  
  - Top Rated Movies  
  - Top Rated TV  
- Navigation to a detailed title screen  

### 📅 Upcoming Tab  
- Vertical list of upcoming titles  

### 🎥 Title Details  
- Poster, title, and overview  
- Embedded trailer playback using YouTube  

### ▶️ Trailer Playback (YouTube)  
- Uses YTPlayerView via YouTube iOS helper  
- Loads trailers using:
  playerView.load(withVideoId: playerVars:)
- Avoids common WKWebView issues (e.g., YouTube Error 153)

---

## 🤖 AI Agent (In Development 🚧)

A key feature currently being developed:

- Personalized movie recommendations based on user preferences  
- Smart ranking using LLM / RAG techniques  
- Integration with streaming platforms to show:
  → Where to watch each movie (Netflix, Disney+, etc.)

Goal: turn Movie Finder into a personal AI movie assistant.

---

## 🧰 Tech Stack  

- Swift / SwiftUI  
- MVVM Architecture  
- async/await + URLSession  
- TMDB API  
- YouTube Data API  
- YouTube iOS Helper (YTPlayerView)  

---

## 🏗️ Project Structure  

ContentView.swift              // Main TabView  
Views/HomeView.swift           // Trending & Top Rated  
Views/UpcomingView.swift       // Upcoming titles  
Views/TitleDetailView.swift    // Details + trailer  
ViewModels/ViewModel.swift     // State & logic  
Services/DataFetcher.swift     // API calls  
Components/YoutubePlayer.swift // Player wrapper  
Config/APIconfig.swift/.json   // API config  
Models/                        // Data models  
Utilities/                     // Constants & errors  

---

## ⚙️ Setup  

### 1. Configure APIs  

Edit Config/APIconfig.json:

```
{
  "tmdbBaseURL": "https://api.themoviedb.org",
  "tmdbAPIKey": "YOUR_TMDB_KEY",
  "youtubeBaseURL": "https://www.youtube.com/embed/",
  "youtubeAPIKey": "YOUR_YOUTUBE_DATA_API_KEY",
  "youtubeSearchURL": "https://www.googleapis.com/youtube/v3/search"
}
```

---

### 2. Add YouTube Player  

Install via Swift Package Manager:

https://github.com/youtube/youtube-ios-player-helper

---

### 3. Run  

- Build & run  
- Open Home / Upcoming  
- Select a title  
- Scroll to Trailer → auto fetch + play  

---

## 🛠️ Troubleshooting  

YouTube Error 153  
- Ensure you're using YTPlayerView (not WKWebView)

Trailer not loading  
- Verify youtubeAPIKey  
- Ensure API returns a valid videoId  

---

## 📸 App Screenshots
<img width="200" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-03-18 at 19 45 44" src="https://github.com/user-attachments/assets/cd52c6cf-4ef6-467c-8c23-fe6ccaf9e00a" />
<img width="200" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-03-18 at 19 42 27" src="https://github.com/user-attachments/assets/7802a515-9243-4d70-9f3b-f058b7db78f7" />
<img width="200" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-03-18 at 19 43 08" src="https://github.com/user-attachments/assets/9734ee31-446c-4da8-8473-a33f19563f4d" />
<img width="200" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-03-18 at 19 43 02" src="https://github.com/user-attachments/assets/ec18b634-3bee-4a08-9c00-19d70e711283" />
<img width="200" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-03-18 at 19 45 50" src="https://github.com/user-attachments/assets/60c8a2b1-6e76-4d33-b29c-2c6043a285db" />



---

## 🔮 Next Steps  

- AI-based personalization (LLM/RAG)  
- Streaming availability (Netflix / Disney+ / etc.)  
- User preferences & history  
- UI/UX improvements  

---

## 💡 Final Note  

This project is actively evolving toward an AI-powered movie discovery platform combining real-time data, personalization, and seamless trailer playback.
