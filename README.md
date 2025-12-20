# email_pb_viewer

QT Flutter Developer Test

## Overview
This project is a Flutter application that loads a locally stored Protocol Buffer (`.pb`) file representing an email message, displays its content (sender, subject, body, image), and verifies the integrity of the email body and attached image using SHA-256 hashes.

The goal is to demonstrate:
- Protocol Buffers usage
- Binary file loading
- Data integrity verification
- Clean Flutter architecture
- State management with Provider
- Light/Dark theme support
- Basic testing


## Project Structure

lib/

├── generated_proto/ # Dart files generated from .proto

├── layouts/ # Reusable layouts

├── services/ # Loader & verification logic

├── repositories/ # Data access

├── widgets/ # Reusable widgets

├── providers/ # State management (Provider)

├── helpers/ # Error handling & utilities

├── screens/ # UI screens

├── theme/ # Light/Dark theme configuration

└── main.dart

## Packages used
- protobuf: ^4.0.0
- crypto: ^3.0.3
- provider: ^6.0.5
- path_provider: ^2.1.2

## Requirements
- Flutter SDK (tested with Flutter 3.22)
- Dart SDK (comes with Flutter)
- Java 11 (for Android builds)
- Code Editor such Android Studio, VSCode
- Protocol Buffers compiler (`protoc`) and Dart plugin (`protoc-gen-dart`).

## How to run the App

### Step 1: Install Protocol Buffers and Dart Plugin (Optional)
- To install `protoc`:
    - On macOS run `brew install protobuf`,
    - On windows, Download from official protobuf GitHub, and Add to PATH
    - On Linux, run `sudo apt install protobuf-compiler`
- To install dart plugin globally, run `dart pub global activate protoc_plugin`

#### Optional: Steps used to generate dart files from `.proto` (not required)
- Generated Dart classes from email_message.proto by running `protoc --dart_out=lib/generated_proto proto/email_message.proto`
- Generated files are located in: `lib/generated_proto`

### Step 2: Sample Serialized Email File
A sample serialized Protocol Buffer file named `sample_email.pb` is **already included** in the `assets/` folder.  
This file follows the defined `.proto` schema and is used by the app at runtime.

- If you already have a `.pb` file that follows the same schema, you may replace `assets/sample_email.pb` with your own file.

- To regenerate the sample file during development, run:
  ```bash
  dart tools/generate_sample_email.dart
- This command generates a new sample_email.pb file at the project root.
- After generation, copy or replace the file in the assets directory:
    ```bash
    cp sample_email.pb assets/sample_email.pb
### Step 3: Run the App
```
flutter pub get
flutter run
```
You can choose android or ios simulator
### Optional: Run test
```
flutter test --reporter expanded
```

App flow:

1. Splash screen appears 
2. Email file is loaded 
3. Integrity verification runs 
4. Email content and verification status are displayed

The app automatically adapts to light/dark mode based on system settings (or manual toggle if enabled).

### Screenshots

<img width="200" height="3120" alt="Screenshot_1766242832" src="https://github.com/user-attachments/assets/a0065515-9e0b-4227-a370-358b210e4088" />
<img width="200" height="3120" alt="Screenshot_1766242430" src="https://github.com/user-attachments/assets/1727932a-3265-4223-8165-8a73a6585ac1" />
<img width="200" height="3120" alt="Screenshot_1766242434" src="https://github.com/user-attachments/assets/0b887ceb-88e7-4bb2-814e-6f372b3c4412" />
<img width="200" height="3120" alt="Screenshot_1766242464" src="https://github.com/user-attachments/assets/18fef5e8-5db6-43e4-aab7-4c881021b693" />
