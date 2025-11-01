# Flutter Flavor Demo

This project demonstrates the implementation of Flutter flavors (also known as build variants) to manage different environments (staging and production) in a Flutter application.

## Overview

Flavors allow you to create different versions of your app with different configurations. This is particularly useful when you need to:
- Maintain separate development and production environments
- Use different API endpoints for different environments
- Have different app names, icons, or themes per environment
- Manage different bundle IDs/application IDs for store deployment

## Project Structure

The project implements flavors through several key components:

### Dart/Flutter Implementation

```dart
lib/
  ├── main_production.dart  // Production entry point
  ├── main_staging.dart     // Staging entry point
  └── my_app.dart          // Main app with flavor-specific logic
```

### Entry Points

We maintain separate entry point files for each flavor:

- `main_production.dart` - Production environment entry point
- `main_staging.dart` - Staging environment entry point

Each entry point initializes the app with its specific flavor:

```dart
void main() {
  runApp(MyApp(flavor: 'production')); // or 'staging'
}
```

### Flavor-Specific Configuration

The `MyApp` widget accepts a flavor parameter and configures the application accordingly:

```dart
class MyApp extends StatelessWidget {
  final String flavor;
  const MyApp({required this.flavor});

  @override
  Widget build(BuildContext context) {
    final bool isStaging = flavor == "staging";
    // Configure app based on flavor
    ...
  }
}
```

### Android Configuration

The Android flavor configuration is handled in `android/app/build.gradle.kts`:

```kotlin
flavorDimensions += "default"

productFlavors {
    create("staging") {
        dimension = "default"
        applicationIdSuffix = ".staging"
        versionNameSuffix = "-staging"
        resValue("string", "app_name", "Flavor Staging")
    }

    create("production") {
        dimension = "default"
        resValue("string", "app_name", "Flavor Production")
    }
}
```

This configuration:
- Creates separate staging and production flavors
- Adds `.staging` suffix to the staging app ID
- Sets different app names for each flavor

## Running the App

To run different flavors of the app, use the following commands:

```bash
# Run staging flavor
flutter run --flavor staging -t lib/main_staging.dart

# Run production flavor
flutter run --flavor production -t lib/main_production.dart
```

## Building the App

To build the app for different flavors:

```bash
# Build APK for staging
flutter build apk --flavor staging -t lib/main_staging.dart

# Build APK for production
flutter build apk --flavor production -t lib/main_production.dart
```

## Environment-Specific Features

The app demonstrates the following flavor-specific features:

1. **App Name**: Different names for staging and production
   - Staging: "Flavor Staging"
   - Production: "Flavor Production"

2. **Theme**: Different primary colors
   - Staging: Orange theme
   - Production: Blue theme

3. **API Endpoints**: Different endpoints per environment
   - Staging: https://api.staging.example.com
   - Production: https://api.production.example.com

## Best Practices

1. **Source Control**: All flavor configurations are version controlled
2. **Clear Separation**: Separate entry points for each flavor
3. **Consistent Naming**: Consistent flavor names across platforms
4. **Gradle Configuration**: Proper Android flavor dimension and configuration
5. **Code Organization**: Clean separation of flavor-specific logic

## Note

This implementation focuses on Android configuration. For iOS configuration, additional setup would be needed in Xcode project settings and schemes.
