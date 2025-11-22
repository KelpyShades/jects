# Jects

A modern Flutter application for managing your projects and portfolio with ease. Jects helps you organize, showcase, and track your development projects across different platforms and categories.

## Features

- **Project Management**: Create, update, and delete projects with comprehensive details
- **Visual Portfolio**: Display projects in an elegant carousel interface
- **Rich Project Details**: 
  - Project name, description, and key features
  - Hero image and gallery images
  - Start and end dates
  - Technologies used
  - Team and role information
  - Project impact description
  - Project URLs (live and GitHub)
- **Project Categorization**: Organize projects by category (Mobile, Web, Cross-Platform, Web3, Other)
- **Project Status**: Track project status (Completed, In Progress, Archived)
- **Featured Projects**: Mark projects as featured for portfolio showcase
- **Image Management**: Upload and manage hero images and gallery images
- **Real-time Updates**: Live synchronization with Supabase backend
- **Authentication**: Secure password-based authentication

## Tech Stack

- **Framework**: Flutter 3.10+
- **State Management**: Riverpod 3.0.3
- **Navigation**: GoRouter 17.0.0
- **Backend**: Supabase (PostgreSQL + Storage)
- **UI Components**: 
  - Carousel Slider for project display
  - Custom form fields and date pickers
  - Image picker for media selection
- **Code Generation**: Freezed for immutable models, JSON Serializable

## Getting Started

### Prerequisites

- Flutter SDK (3.10.0 or higher)
- Dart SDK
- Supabase account and project
- Environment variables file (`.env`)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd jects
```

2. Install dependencies:
```bash
flutter pub get
```

3. Set up environment variables:
Create a `.env` file in the root directory with your Supabase credentials:
```
SUPABASE_URL=your_supabase_url
SUPABASE_ANON_KEY=your_supabase_anon_key
```

4. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── core/
│   ├── router.dart          # Navigation configuration
│   ├── theme.dart           # App theme and colors
│   ├── utils.dart           # Utility functions
│   └── Widgets/             # Reusable widgets
├── features/
│   ├── authentication/      # Auth logic and views
│   └── projects/
│       ├── data/            # Models and repository
│       ├── logic/            # State management (providers)
│       └── views/           # UI screens and widgets
└── main.dart                # App entry point
```

## Key Features Implementation

### Project Creation Flow
A 6-step onboarding process guides users through:
1. Basic information (name, description, features, dates)
2. Hero image selection
3. Gallery images selection
4. Links and technologies
5. Team and impact details
6. Status, category, and featured toggle

### Project Updates
Comprehensive update screen allowing modification of all project fields in a single view with save and delete functionality.

### Real-time Synchronization
Projects are synchronized in real-time using Supabase streams, ensuring immediate updates across all devices.

## Building for Production

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## Environment Setup

The app requires the following environment variables:
- `SUPABASE_URL`: Your Supabase project URL
- `SUPABASE_ANON_KEY`: Your Supabase anonymous key

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is private and not intended for public distribution.

## Version

Current version: **1.2.0**
