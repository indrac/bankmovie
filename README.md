# BankMovie - iOS Movie Database App

A feature-rich iOS application built with SwiftUI that provides movie information using The Movie Database (TMDB) API.

## Features

- **Popular Movies**: Browse trending and popular movies
-  **Search**: Search for movies by title with debounced search
- **Movie Details**: View detailed information about each movie
- **Favorites**: Save your favorite movies locally with CoreData
- **Image Caching**: Optimized image loading with memory cache
- **Data Caching**: Cache-first approach for better performance
- **Pagination**: Infinite scroll for browsing more movies
- **Error Handling**: Informative error messages
- **Pull to Refresh**: Refresh movie lists

## Architecture

This project follows the **MVVM (Model-View-ViewModel)** architecture pattern:

```
BankMovie/
├── Models/                  # Data models
│   └── Movie.swift
├── ViewModels/              # Business logic
│   ├── MoviesViewModel.swift
│   ├── SearchViewModel.swift
│   ├── MovieDetailViewModel.swift
│   └── FavoritesViewModel.swift
├── Views/                   # UI Components
│   ├── Components/
│   │   ├── CachedAsyncImage.swift
│   │   └── MovieCardView.swift
│   ├── MoviesListView.swift
│   ├── SearchMoviesView.swift
│   ├── MovieDetailView.swift
│   └── FavoritesView.swift
├── Services/                # Network & Storage
│   ├── NetworkService.swift
│   ├── CacheService.swift
│   ├── ImageCacheService.swift
│   ├── PersistenceController.swift
│   └── NetworkError.swift
├── Configuration/           # API Configuration
│   └── APIConfiguration.swift
├── CoreData/                # CoreData Model
│   └── BankMovie.xcdatamodeld
├── Utilities/               # Helper files
│   └── GenreData.swift
├── ContentView.swift        # Main Tab View
└── BankMovieApp.swift       # App Entry Point
```

## Setup Instructions

### 1. Build and Run

1. Open `BankMovie.xcodeproj` in Xcode
2. Select your target device (iOS 14.0 or later)
3. Build and run the project (⌘R)

## Requirements

- **iOS**: 14.0 or later
- **Xcode**: 14.0 or later
- **Swift**: 5.7 or later
- **Internet Connection**: Required for fetching movie data

## API Endpoints Used

- `/movie/popular`: Get popular movies
- `/search/movie`: Search for movies
- `/movie/{id}`: Get movie details
- `/discover/movie`: Discover movies by genre (for future filtering)

## Error Handling

The app provides informative error messages for:
- Network failures
- Invalid API responses
- Decoding errors
- Server errors (401, 404, etc.)
- No internet connection

## Future Enhancements

- [ ] Genre-based filtering
- [ ] Movie recommendations
- [ ] Watch providers information
- [ ] Movie trailers
- [ ] Cast and crew information
- [ ] User reviews
- [ ] Dark mode support customization
- [ ] Multiple language support
---

**Note**: This app uses TMDB API but is not endorsed or certified by TMDB.
