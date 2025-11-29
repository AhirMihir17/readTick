
# ReadTick

ReadTick  is a Flutter-based mobile app that displays a list of users fetched from an API.
Each post includes a timer countdown and can be marked as read when opened.

The app uses BLoC (Cubit) for efficient state management.

It also supports local data saving for offline access.

Here i am using SharedPreference for Local Data Store.

# Features & Architecture
State Management: Uses flutter_bloc for clear separation of UI and logic.

Responsive UI: flutter_screenutil adapts the app for different screen sizes.

Networking: http package handles API calls.

Visibility Tracking: visibility_detector detects widget visibility.

Local Storage: shared_preferences stores simple app data.

# Libraries Used
flutter_bloc – State management

flutter_screenutil – Responsive UI

http – Network requests

visibility_detector – Detect widget visibility

shared_preferences – Local storage

cupertino_icons – Icons

# Project Structure
lib/screens – UI screens

lib/common_widgets – Reusable widget

lib/home_screen Or user_detail/cubit – State management

lib/model – Data models

lib/network_helper – API handling

lib/style – Colors and text styles