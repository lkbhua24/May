# Urban Walker (探店神器)

A local-first, privacy-focused store exploration and city roaming recorder app built with Flutter.

## Project Structure

```
lib/
├── core/                   # Core configuration
│   ├── constants/          # App constants
│   ├── theme/              # App theme (Minimalist)
│   └── routes/             # Navigation (GoRouter)
├── data/                   # Data layer
│   ├── models/             # Hive Models (Store, Trace)
│   └── services/           # Services (Storage, Location)
├── features/               # Feature layer
│   ├── home/               # Main Shell (Bottom Nav)
│   ├── store/              # Store Management
│   ├── trace/              # Map & Trace
│   └── settings/           # Settings & Backup
└── main.dart               # Entry point
```

## Setup

1.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

2.  **Generate Hive Adapters**:
    Since we use Hive for local storage, you need to generate the type adapters.
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```

3.  **Run the App**:
    ```bash
    flutter run
    ```

## Key Features (MVP)

*   **Store Recording**: Log your favorite spots with ratings, tags, and photos.
*   **Trace Recording**: Track your city walks (optimized for battery).
*   **Privacy First**: All data is stored locally.
*   **Minimalist UI**: Distraction-free interface.

## Next Steps

1.  Implement `StoreListScreen` to display data from Hive.
2.  Implement `AddStoreScreen` with image picker.
3.  Integrate `flutter_map` in `TraceScreen`.
