# Recipe Detail UI with Flutter

**This project is a mobile application component developed using Dart and Flutter to create an interface that displays visuals and details of recipes.**


## About the Project

This project focuses on the detailed presentation of a single food recipe. The main goal was to practice advanced UI layout techniques in Flutter, utilizing widgets like `Expanded`, `Spacer`, `Row`, and `Column` to create a structured and appealing display.

* **UI/UX Excellence:** The design uses a dominant **Orange** theme, reminiscent of cooking and culinary apps, providing a warm and inviting look.
* **Responsive Layout:** The application dynamically calculates widget sizes (text size, button height, padding) using `MediaQuery` to ensure the layout remains visually consistent and functional across various mobile devices and screen sizes.
* **Reusable Widget:** A custom `Yazi` widget is implemented to standardize text styling and size across the page.


## Technologies

    **Main Language** : **Dart**  The foundational language for the entire application logic. 
    **Framework** : **Flutter SDK**  Used to build the native, declarative UI components. 


## Key Features

The application provides a feature-rich interface for viewing a recipe:

* **Header Image:** Prominent display of the food item's image (`images/yemekresim.jpeg`) covering the full width.
* **Interactive Buttons:** Horizontally expanded "BEĞEN" (Like) and "YORUM YAP" (Comment) buttons with distinct colors and full-width layout, utilizing `TextButton` with custom styling.
* **Recipe Metadata:** Clear presentation of the recipe title ("Köfte"), a brief description, and the publication date.
* **Detailed Instructions:** A dedicated section for the full recipe instructions, ensuring readability via the custom `Yazi` widget.
* **Scrolling Support:** Uses `SingleChildScrollView` to guarantee the entire content is viewable on smaller screens.
