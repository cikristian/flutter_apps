# Flutter Dashboard Application

This project is a Flutter-based dashboard application that provides various metrics and visualizations for users. It is designed to be user-friendly and responsive, making it suitable for both mobile and web platforms.

## Project Structure

- **lib/**: Contains the main application code.
  - **main.dart**: Entry point of the application.
  - **app.dart**: Main application widget that sets up routing and structure.
  - **src/screens/**: Contains the different screens of the application.
    - **dashboard_screen.dart**: Main dashboard interface.
    - **analytics_screen.dart**: Detailed analytics and insights.
    - **settings_screen.dart**: Application settings configuration.
  - **src/widgets/**: Contains reusable widgets.
    - **side_nav.dart**: Side navigation menu.
    - **top_bar.dart**: Top navigation bar.
    - **stat_card.dart**: Displays statistics in card format.
    - **chart_widget.dart**: Renders charts for data representation.
  - **src/models/**: Contains data models.
    - **metric.dart**: Defines the structure of dashboard data.
  - **src/services/**: Handles API calls and data fetching.
    - **api_service.dart**: API service class.
  - **src/providers/**: Manages state and data.
    - **dashboard_provider.dart**: Dashboard state management.
  - **src/themes/**: Defines the application's theme.
    - **app_theme.dart**: Color scheme and text styles.
  - **src/utils/**: Utility functions for data formatting.
    - **formatters.dart**: Functions for date and number formatting.

- **test/**: Contains widget tests for the application.
  - **widget_test.dart**: Tests to ensure UI behaves as expected.

- **pubspec.yaml**: Configuration file for dependencies and assets.

- **analysis_options.yaml**: Dart code analysis options.

- **.gitignore**: Specifies files to be ignored by version control.

## Getting Started

To run the application, follow these steps:

1. Clone the repository:
   ```
   git clone <repository-url>
   ```

2. Navigate to the project directory:
   ```
   cd flutter_dashboard_app
   ```

3. Install the dependencies:
   ```
   flutter pub get
   ```

4. Run the application:
   ```
   flutter run
   ```

## Usage

Once the application is running, you will be presented with the main dashboard interface. From there, you can navigate to different screens such as Analytics and Settings using the side navigation menu.

## Contributing

Contributions are welcome! Please feel free to submit a pull request or open an issue for any suggestions or improvements.

## License

This project is licensed under the MIT License. See the LICENSE file for details.