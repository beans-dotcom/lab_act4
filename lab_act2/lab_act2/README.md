 Lab Activity 3: Discussion

Widget Integration Overview
In Lab Activity 3, custom modular widgets (`PostCard`, `CustomInfo`, `CustomButton`, and `CustomText`) were integrated into core application screens such as `ProfileScreen`, `NewsFeedScreen`, and `HomeScreen`. Integration was achieved by importing the widget files, instantiating them with required constructor parameters (such as user details, timestamps, post contents, and image pathways), and embedding them within layout containers like `Column`, `ListView.builder`, and `NestedScrollView` tabs.

Challenges Encountered and Solutions
1. Naming Conventions and Class Mismatches:**
   Challenge:* Refactoring code files to comply with course naming conventions (snake_case filenames, PascalCase classes) caused temporary compilation and undefined method errors where screen files were still referencing old class names (e.g., `NewsFeedCard` or `Notification`).
   Solution:* Systematically updated class declarations, constructors, and screen references to use unified names (`PostCard`, `CustomInfo`) with synchronized named parameters.
2. Import Path and Casing Discrepancies:**
   Challenge:* Dart analyzers threw path-resolution warnings when local widget imports referenced incorrect file casing (e.g., `CustomText.dart` instead of `custom_text.dart`).
   Solution:* Standardized all local file imports to strictly match lowercase snake_case filename paths.
3. Screen Navigation Wiring:**
   Challenge:* Integrating `ProfileScreen` into `HomeScreen` initially rendered a blank placeholder label because the `PageView` controller was mapped to a static text widget rather than the actual screen component.
   Solution:* Properly imported `ProfileScreen.dart` and replaced the placeholder widget inside the `HomeScreen` page view array to render the full profile layout with interactive tabs.