# Flutter E-Commerce App

A complete e-commerce mobile application built with Flutter, Firebase, and Provider state management.

## Features

### ✅ Authentication
- **Email & Password Sign Up/Login** using Firebase Authentication
- **Google Sign-In** integration
- User profile management with Firestore
- Secure authentication flow

### ✅ Home Screen (Product Listing)
- **Grid View** of products with images, names, and prices
- **Search functionality** to find products
- **Category filtering** (Electronics, Clothing, Books, Home)
- **Favorite/Wishlist** functionality with heart icons
- **Add to Cart** directly from product cards
- **Pull-to-refresh** for updated product list

### ✅ Product Details Screen
- **Large product images** with zoom capability
- **Detailed product descriptions**
- **Price display** with quantity selector
- **Add to Cart** with quantity selection
- **Buy Now** option for quick purchase
- **Favorite toggle** functionality

### ✅ Cart Screen
- **Cart item management** with quantity controls
- **Real-time price calculation**
- **Remove items** from cart
- **Checkout process** with shipping address
- **Order placement** with Firestore integration

### ✅ Order Management
- **Order history** with status tracking
- **Order details** with item breakdown
- **Order cancellation** for pending orders
- **Shipping address** management
- **Order status** updates (pending, processing, shipped, delivered, cancelled)

### ✅ Profile Screen
- **User information** display and editing
- **Profile photo** management (with image picker)
- **Settings section** for app preferences
- **Logout functionality**
- **Member since** information

## Tech Stack

- **Frontend**: Flutter
- **Backend**: Firebase
- **Authentication**: Firebase Auth
- **Database**: Cloud Firestore
- **Storage**: Firebase Storage
- **State Management**: Provider
- **Image Loading**: Cached Network Image
- **Image Picker**: Image Picker

## Setup Instructions

### 1. Prerequisites
- Flutter SDK (latest stable version)
- Android Studio / VS Code
- Firebase project
- Google Cloud account

### 2. Firebase Setup

#### Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project
3. Enable Authentication with Email/Password and Google Sign-In
4. Create a Firestore database
5. Set up Firebase Storage

#### Configure Flutter App
1. Add your Android app to Firebase project
2. Download `google-services.json` and place it in `android/app/`
3. Add your iOS app to Firebase project (if needed)
4. Download `GoogleService-Info.plist` and place it in `ios/Runner/`

### 3. Install Dependencies
```bash
flutter pub get
```

### 4. Firebase Configuration
1. Update `lib/firebase_options.dart` with your Firebase configuration
2. Enable Firestore rules for read/write access
3. Configure Authentication providers

### 5. Run the App
```bash
flutter run
```

## Project Structure

```
lib/
├── models/                 # Data models
│   ├── user_model.dart
│   ├── product_model.dart
│   ├── cart_item_model.dart
│   └── order_model.dart
├── services/              # Firebase services
│   ├── auth_service.dart
│   ├── product_service.dart
│   ├── cart_service.dart
│   └── order_service.dart
├── viewmodels/           # State management
│   ├── login_viewmodel.dart
│   ├── signup_viewmodel.dart
│   ├── product_viewmodel.dart
│   ├── cart_viewmodel.dart
│   └── order_viewmodel.dart
├── view/                 # UI screens
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── home_screen.dart
│   ├── product_details_screen.dart
│   ├── cart_screen.dart
│   ├── order_screen.dart
│   └── profile_screen.dart
├── utils/                # Utilities
│   └── sample_data.dart
├── firebase_options.dart # Firebase configuration
└── main.dart            # App entry point
```

## Sample Data

To add sample products for testing, you can use the `SampleData` utility:

```dart
// Add sample products
await SampleData.addSampleProducts();

// Clear all products
await SampleData.clearProducts();
```

## Key Features Implementation

### State Management with Provider
- Centralized state management for all app features
- Reactive UI updates based on state changes
- Clean separation of business logic and UI

### Firebase Integration
- Real-time data synchronization
- Offline support with Firestore
- Secure authentication and authorization
- Scalable cloud infrastructure

### Modern UI/UX
- Material Design 3 components
- Responsive layout for different screen sizes
- Smooth animations and transitions
- Intuitive navigation with bottom tabs

## Security Features

- Firebase Security Rules for data protection
- User authentication and authorization
- Secure API calls with Firebase SDK
- Input validation and sanitization

## Performance Optimizations

- Cached network images for faster loading
- Efficient state management with Provider
- Optimized Firestore queries
- Lazy loading for product lists

## Future Enhancements

- [ ] Payment gateway integration (Stripe/PayPal)
- [ ] Push notifications
- [ ] Product reviews and ratings
- [ ] Advanced search filters
- [ ] Wishlist functionality
- [ ] Order tracking
- [ ] Admin panel
- [ ] Multi-language support
- [ ] Dark mode theme
- [ ] Offline mode with local storage

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the GitHub repository.
