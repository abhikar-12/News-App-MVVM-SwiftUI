# News-App-MVVM-SwiftUI

A modern News App built using SwiftUI, MVVM Architecture, and Async/Await. The app fetches the latest news articles from a REST API, displays them in a clean list interface, and allows users to view detailed information about each article.

<img width="311" height="605" alt="Screenshot 2026-06-02 at 5 25 01 PM" src="https://github.com/user-attachments/assets/70b09f57-2916-4eed-97bd-43b2060e0cfc" />
<img width="311" height="605" alt="Screenshot 2026-06-02 at 5 25 19 PM" src="https://github.com/user-attachments/assets/5426c0f6-14cd-4e2a-9805-0dd42eced1c7" />




**🚀 Features**

    Fetch latest news articles from an API    
    Modern Swift Concurrency (async/await)
    MVVM Architecture
    JSON Parsing with Codable
    Reusable Networking Layer (APIService)
    Loading States with ProgressView
    Error Handling
    Article Detail Screen
    NavigationStack & NavigationLink
    Remote Image Loading with AsyncImage
    Clean and responsive SwiftUI UI

**🛠 Tech Stack**

    Swift 5
    SwiftUI
    MVVM
    URLSession
    Async/Await
    Codable
    NavigationStack
    AsyncImage

**📂 Project Structure**

    NewsApp
    │
    ├── Models
    │   └── Article.swift
    │
    ├── Services
    │   └── APIService.swift
    │
    ├── ViewModels
    │   └── NewsViewModel.swift
    │
    ├── Views
    │   ├── NewsListView.swift
    │   └── NewsDetailView.swift
    │
    └── Resources

**📚 Learning Objectives**

    This project demonstrates:
    Consuming REST APIs in SwiftUI
    Building reusable networking code
    Managing asynchronous operations with async/await
    State management using ObservableObject and @Published
    Navigation between screens in SwiftUI
    Handling loading and error states effectively
