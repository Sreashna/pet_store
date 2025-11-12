

---

# PetStore App

The **PetStore App** is a Flutter-based mobile application for browsing and purchasing pet-related products. The app features a clean UI and a range of functionalities such as location fetching, custom JSON handling, and state management using GetX.

## Features

* **Location Fetching**: Automatically fetch the user's location.
* **Custom JSON Parsing**: Parse and display data from custom JSON sources.
* **Attractive UI**: Modern, responsive design for smooth navigation.
* **Favourites**: Users can save pets/products to their favorites.
* **Categories**: Browse products by categories like Dogs, Cats, Accessories, etc.
* **Add to Cart & Buy Now**: Add items to the cart and complete purchases instantly.
* **Product Details**: View detailed product information including images and descriptions.
* **State Management**: Use GetX for efficient state management.

## Installation

1. **Clone the repository**:

   ```bash
   git clone https://github.com/yourusername/petstore_app.git
   cd petstore_app
   ```

2. **Install dependencies**:

   ```bash
   flutter pub get
   ```

3. **Run the app**:

   ```bash
   flutter run
   ```

## Folder Structure

```
lib/
├── controllers/          # GetX state controllers
├── models/               # Data models for JSON parsing
├── screens/              # UI screens (Home, Cart, Details, etc.)
├── services/             # API & location services
└── widgets/              # Reusable UI components

