🚀 Flutter API Master App (Neuro App Flutter Internship Week 6)
A comprehensive Flutter project demonstrating advanced REST API consumption, standalone CRUD operations, and scalable state management using the Provider pattern.

📋 Table of Contents
Task 6.1: Basic GET Request

Task 6.2: Standalone CRUD (MockAPI)

Task 6.3: Search & Infinite Pagination

Task 6.4: Image Compression & Upload

Project Architecture

🛠️ Task 6.1: Basic GET Request
Service: Fetches data from jsonplaceholder.typicode.com.

Implementation: Utilizes FutureBuilder to handle data, loading, and error states.

Feature: Clean UI with a custom PostCard widget and background blur effects.

🛠️ Task 6.2: Standalone CRUD (MockAPI)
Architecture Note: This module is designed as an "Alone Class" system. It does not rely on global state providers, making it highly portable.

Operations: Full Create, Read, Update, and Delete logic.

Editor: A dual-purpose PostEditorPage that handles both new entries and existing updates.

Database: Integrated with MockAPI for persistent cloud storage.

🛠️ Task 6.3: Search & Infinite Pagination
State Management: Powered by UserProvider.

Infinite Scrolling: Automatically fetches the next page of users when the scroll reaches 90% of the screen.

Real-time Search: A local search implementation that filters through the cached user list instantly.

State Handling: Uses custom Enums (initial, loading, loaded, error) for precise UI control.

🛠️ Task 6.4: Image Compression & Upload
Optimization: Uses flutter_image_compress to reduce image size before transmission to save user data.

Networking: Implements http.MultipartRequest for binary file uploads to the EscuelaJS API.

Picker: Integrated with image_picker for gallery access.
🏗️ Project Architecture
The project follows a clean directory structure to separate data logic from UI components:


using clean architecture
lib/
├── data/           # API Services (CrudApiService, UserApiService, ImageService)
├── domain/         # Data Models (Post, UserEntity, CrudPost)
├── presentation/
│   ├── screens/    # Task-specific Screens (CRUD, Community Hub, Image Portal)
│   └── widget/     # Reusable UI & Providers (UserProvider, ImageUploadProvider)
└── main.dart       # App entry & Provider initialization