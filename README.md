# Little Lemon – Digital Menu

A modern, interactive menu application for iOS that allows diners to browse food, drinks, and desserts with advanced filtering and sorting capabilities.

## App Preview

<p align="center">
  <img src="documentation/preview.gif" alt="App Preview" width="300" />
</p>

| **Main Menu Grid** | **Filter & Sort** | **Item Details** |
|:---:|:---:|:---:|
| ![Main Menu Grid](documentation/ScreenMenuItem.png) | ![Filter Options](documentation/ScreenMenuItemsOptionView.png) | ![Item Details](documentation/ScreenMenuItemDetailsView.png) |

## Key Features

*   **Categorized Menu Grid**: Efficiently renders a varied menu using a responsive grid layout, categorized into Food, Drinks, and Desserts.
*   **Smart Filtering**: Instantly filters menu items by category (e.g., show only Drinks and Desserts) with a seamless user experience.
*   **Dynamic Sorting**: Sorts menu items by Popularity, Price ($-$$$), or Alphabetically (A-Z) to help users find what they crave.
*   **Detailed Item View**: Showcases high-quality visuals, pricing, order popularity, and ingredient lists for every dish.
*   **Realistic Data Simulation**: Uses a robust mock data layer to simulate real-world variety in pricing and popularity.

## Outcome & Achievements

This project demonstrates a production-level approach to iOS development, highlighting:

*   **Modern SwiftUI Architecture**: Implements a clean MVVM (Model-View-ViewModel) pattern, separating business logic from UI code for improved maintainability and testability.
*   **User-Centric UI/UX**: Features a polished interface utilizing `LazyVGrid`, custom navigation components, and intuitive modal sheets for settings.
*   **Modular Codebase**: Enforces strict separation of concerns with dedicated protocols (`MenuItemProtocol`) and reusable views (`MenuItemGridItem`, `CategorySelectionRow`).
*   **Data Integrity & Testing**: Includes comprehensive unit tests ensuring reliability of the data models and business logic.
*   **Performance Optimization**: Utilizes lazy loading for grid rendering to ensure smooth performace even with larger datasets.

## Technologies Used

*   Swift
*   SwiftUI
*   Xcode
*   XCTest

## Project Structure

*   `Views/`: Contains all UI components including the Main Menu, Details, and Option sheets.
*   `ViewModels/`: Handles state management and logic for filtering and sorting.
*   `Models/`: Defines data structures and protocols (MenuItem, MenuCategory, Ingredient).
*   `Data/`: Manages mock data generation for the application.
*   `Tests/`: Unit tests for verifying model logic.

## Setup & Running the App

1.  Open `LittleLemonDinnerMenu.xcodeproj` in Xcode.
2.  Select an iOS Simulator (e.g., iPhone 15).
3.  Press **Cmd + R** to build and run.
4.  Navigate through the menu, tap the settings icon to filter/sort, and select items to view full details.

## Future Improvements

*   **Search Functionality**: Implement a search bar to find specific dishes by name.
*   **Persistence**: Integrate Core Data to save user favorites or order history.
*   **Networking**: Replace mock data with a real API fetch to a backend service.

## Acknowledgments

Original concept inspired by the Little Lemon restaurant app learning project.
