# BankMovie - iOS Movie Database App

A feature-rich iOS application built with SwiftUI that provides movie information using The Movie Database (TMDB) API.

## Features

✅ **Popular Movies**: Browse trending and popular movies
✅ **Search**: Search for movies by title with debounced search
✅ **Movie Details**: View detailed information about each movie
✅ **Favorites**: Save your favorite movies locally with CoreData
✅ **Image Caching**: Optimized image loading with memory cache
✅ **Data Caching**: Cache-first approach for better performance
✅ **Pagination**: Infinite scroll for browsing more movies
✅ **Error Handling**: Informative error messages
✅ **Pull to Refresh**: Refresh movie lists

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

### 1. Get TMDB API Key

1. Go to [The Movie Database (TMDB)](https://www.themoviedb.org/)
2. Create a free account
3. Navigate to Settings → API
4. Request an API key (free)
5. Copy your API key

### 2. Configure the App

Open the file `Configuration/APIConfiguration.swift` and replace `YOUR_API_KEY_HERE` with your actual TMDB API key:

```swift
static let apiKey = "YOUR_ACTUAL_API_KEY_HERE"
```

### 3. Build and Run

1. Open `BankMovie.xcodeproj` in Xcode
2. Select your target device (iOS 14.0 or later)
3. Build and run the project (⌘R)

## Key Components

### 1. **Network Layer**
- **NetworkService**: Handles all API requests with async/await
- **CacheService**: Implements cache-first strategy for data
- **NetworkError**: Comprehensive error handling

### 2. **Image Management**
- **ImageCacheService**: NSCache-based image caching
- **CachedAsyncImage**: Reusable async image component with caching

### 3. **Local Storage**
- **CoreData**: For storing favorite movies
- **PersistenceController**: Manages CoreData operations
- Cache expiration (1 hour default)

### 4. **ViewModels**
- **MoviesViewModel**: Manages popular movies list with pagination
- **SearchViewModel**: Handles search with debouncing (500ms)
- **MovieDetailViewModel**: Manages movie details and favorites
- **FavoritesViewModel**: Manages favorite movies list

### 5. **Views**
- **MoviesListView**: Grid display of popular movies
- **SearchMoviesView**: Search interface with results
- **MovieDetailView**: Detailed movie information
- **FavoritesView**: List of saved favorite movies

## Performance Optimizations

1. **Cache-First Strategy**: Data is fetched from cache before making network requests
2. **Image Caching**: Images are cached in memory to reduce network calls
3. **Lazy Loading**: Using LazyVStack and LazyVGrid for efficient rendering
4. **Debounced Search**: 500ms delay to prevent excessive API calls
5. **Pagination**: Load more movies as user scrolls
6. **Background Tasks**: Network calls using async/await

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

## Testing

To test the app:

1. **Popular Movies**: Should load automatically on app launch
2. **Search**: Type a movie name and wait 500ms for results
3. **Details**: Tap any movie to see full details
4. **Favorites**: 
   - Tap heart icon to add/remove favorites
   - Swipe left on favorite items to delete
   - Use search bar to filter favorites
5. **Pagination**: Scroll to bottom to load more movies
6. **Pull to Refresh**: Pull down on movie list to refresh

## Troubleshooting

**Problem**: Movies not loading
- **Solution**: Check your API key in `APIConfiguration.swift`
- **Solution**: Verify internet connection

**Problem**: Images not showing
- **Solution**: Check TMDB image server status
- **Solution**: Verify image URLs are valid

**Problem**: CoreData errors
- **Solution**: Reset app data (delete and reinstall)
- **Solution**: Check Core Data model configuration

## Credits

- **Movie Data**: [The Movie Database (TMDB)](https://www.themoviedb.org/)
- **Developer**: Indra Cahyadi
- **Architecture**: MVVM Pattern

## License

This project is for educational and portfolio purposes.

---

**Note**: This app uses TMDB API but is not endorsed or certified by TMDB.
