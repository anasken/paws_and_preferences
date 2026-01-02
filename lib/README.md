🐾 Paws & Preferences
A mobile-first swipe-based web application that helps users discover their cat preferences by liking or disliking cat images, inspired by swipe interactions in popular dating apps.

✨ Features
-Swipe right to like a cat
-Swipe left to dislike a cat
-Progress bar indicating browsing progress
-Summary screen showing liked cats
-Restart flow to discover a new set of cats
-Optimized for mobile and web

🛠 Tech Stack
-Flutter (Web)

Dart
-Cat images sourced from Cataas

🎯 Design & Technical Decisions
-Flutter was chosen for its mobile-first design and smooth gesture handling.
-No database is used as persistence is not required for this task.
-No API integration is required; cat images are retrieved via Cataas image URLs with random parameters.
-Gesture handling uses horizontal drag detection to ensure compatibility across web and mobile devices.
-UI/UX is intentionally kept simple to avoid over-engineering and to focus on usability.

🚀 Getting Started

Prerequisites
-Flutter SDK installed
