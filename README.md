# WisataID

**WisataID** is a native iOS application for discovering tourist destinations across Indonesia. It allows users to explore destinations, view detailed information, search for places, and save their favorite destinations for easy access.

## Features

- **Explore Destinations** — Browse a collection of tourist destinations in Indonesia.
- **Search Destinations** — Find destinations by name using the search feature.
- **Destination Details** — View detailed information, including descriptions, addresses, and location coordinates.
- **Favorite Destinations** — Save and remove favorite destinations.
- **Persistent Favorites** — Favorite destinations are stored locally and remain available between app sessions.
- **About** — View application and developer information.

## Tech Stack

WisataID is built using native iOS technologies and the following libraries:

| Technology | Purpose |
|---|---|
| Swift | Primary programming language |
| SwiftUI | User interface |
| Alamofire | Networking and API requests |
| Combine | Reactive programming and data flow |
| SwiftData | Local data persistence |
| Swinject | Dependency injection |
| SwiftLint | Code quality and style enforcement |
| XCTest | Unit testing |

## Architecture

The application follows **Clean Architecture** with a Presenter-based presentation approach.

The codebase separates responsibilities into distinct layers:

- **Presentation** — Handles UI state and user interactions through SwiftUI views and presenters.
- **Domain** — Contains business logic, models, and repository protocols.
- **Data** — Handles remote and local data sources, repository implementations, and data mapping.
- **Dependency Injection** — Manages dependency registration and resolution using Swinject.

### Modularization

WisataID uses a modular structure to improve code organization, maintainability, and reusability.

The project is organized into the following modules:

```text
WisataID
├── About
├── Home
├── Detail
├── Favorite
├── Data
├── Common
└── WisataIDCore
```

**Module responsibilities:**

| Module | Responsibility |
|---|---|
| About | About screen and developer information |
| Home | Destination listing and search |
| Detail | Destination detail screen |
| Favorite | Favorite destination screen |
| Data | Remote and local data handling |
| Common | Shared UI components and extensions |
| WisataIDCore | Shared domain models, protocols, and core components |

## API

WisataID uses the [Dicoding Tourism API](https://tourism-api.dicoding.dev/) to retrieve tourist destination information.

**Base URL:**

```text
https://tourism-api.dicoding.dev
```

### Available Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/list` | Retrieve all destinations |
| GET | `/detail/{id}` | Retrieve destination details |
| GET | `/search?q={keyword}` | Search destinations |

## Requirements

- macOS with Xcode installed
- Swift-compatible Xcode version
- iOS Simulator

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/aishaatiko/WisataID.git
cd WisataID
```

### 2. Open the Project

Open the Xcode project:

```bash
open WisataID.xcodeproj
```

### 3. Resolve Dependencies

Xcode uses Swift Package Manager (SPM) to resolve the required dependencies.

In Xcode, navigate to:

**File → Packages → Resolve Package Versions**

### 4. Run the Application

1. Select the `WisataID` scheme.
2. Choose an available iOS Simulator.
3. Click **Run** or press `Cmd + R`.

## Testing

WisataID uses XCTest for unit testing.

To run the tests:

1. Open the project in Xcode.
2. Select the `WisataID` scheme.
3. Press `Cmd + U` to execute the test suite.

## Continuous Integration

The project uses GitHub Actions to automate development checks, including:

- SwiftLint code analysis.
- Dependency resolution.
- Build and test execution.

Workflow configurations are available in the `.github/workflows` directory.

## Project Structure

```text
WisataID/
├── WisataID/
│   ├── App/
│   └── Assets.xcassets/
├── WisataIDModules/
│   ├── Sources/
│   │   ├── About/
│   │   ├── Common/
│   │   ├── Data/
│   │   ├── Detail/
│   │   ├── Favorite/
│   │   └── Home/
│   └── Package.swift
├── WisataIDTests/
└── WisataID.xcodeproj/
```

## License

This project is developed for learning and personal development purposes.
