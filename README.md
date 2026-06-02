# LivOra – YouTube Live Status Checker

LivOra is a Flutter application that allows users to check whether a YouTube channel is currently live by simply entering the channel name.

The application uses the YouTube Data API v3 to fetch live stream information and provides a clean, responsive UI suitable for web and mobile platforms.

---

## Features

- Search YouTube channels by name
- Detect whether a channel is currently live
- Display live stream title
- Display live stream thumbnail
- Show concurrent viewers count
- Show live stream start time
- Open live stream directly on YouTube
- Responsive UI for Mobile, Tablet, and Web
- Error handling for invalid channel names
- Offline state detection
- Animated live stream card transitions

---

## Tech Stack

### Frontend
- Flutter
- Dart

### API
- YouTube Data API v3

### Packages Used
- http
- url_launcher

---

## Project Structure

```text
lib/
│
├── core/
│   └── theme/
│
├── models/
│   └── live_stream_model.dart
│
├── services/
│   └── youtube_service.dart
│
├── screens/
│   └── home_screen.dart
│
├── widgets/
│   └── live_info_card.dart
│
└── main.dart
