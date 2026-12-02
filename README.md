# Hospedale Provider — Doctor App

The companion app for healthcare providers on the Hospedale platform: manage appointments, track patient visits, and handle medical report workflows.

Available on the App Store: https://apps.apple.com/ng/app/hospedale-provider/id6804744644

## Features

- Appointment management (accept, reschedule, complete)
- Patient visit tracking
- Medical report workflows
- Video consultations (Agora RTC)
- Real-time chat with patients (Pusher)
- Social sign-in (Google, Apple)
- Push notifications (Firebase Cloud Messaging + local notifications)
- Google Maps / location for visits
- Multi-language support (intl)

## Tech stack

- Flutter / Dart
- State management: BLoC/Cubit (flutter_bloc, hydrated_bloc)
- Networking: Dio + Retrofit, HTTP/2, cache and smart-retry interceptors
- Dependency injection: get_it + injectable
- Immutable models: Freezed
- Agora RTC Engine for video calls
- Pusher Channels for real-time chat
- Firebase: Cloud Messaging, Crashlytics
- Authentication: Google Sign-In, Sign in with Apple, JWT
