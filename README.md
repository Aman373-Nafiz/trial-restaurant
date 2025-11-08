# Food Delivery App 🍔

A modern, feature-rich food delivery application built with Flutter, implementing Clean Architecture and BLoC state management pattern.

## 📱 Features

### Core Functionality
- **Home Screen** with multiple sections:
  - Address display with notification indicator
  - Search bar for food and restaurants
  - Auto-sliding banner carousel with indicators
  - Category browsing
  - Popular food nearby
  - Food campaigns with discounts
  - Restaurant listings with pagination
  
- **Custom Bottom Navigation** with floating cart button
- **Pull-to-refresh** functionality
- **Infinite scroll** for restaurant list
- **Responsive design** that adapts to all screen sizes

### UI/UX Highlights
- Clean, modern interface with green (#00A651) and navy (#2D3142) color scheme
- Smooth animations and transitions
- Cached network images for better performance
- Loading states and error handling
- Star ratings and pricing display
- Discount badges on campaign items

## 🏗️ Architecture

This project follows **Clean Architecture** principles with **BLoC** (Business Logic Component) pattern for state management.

## ScreenShots & Videos

![alt text](<trial res pic1.jpg>)

![alt text](<trial res pic 2.jpg>)

![alt text](<trial res pic 3-1.jpg>)

<video controls src="trail res.mp4" title="Title"></video>

### Project Structure
```
lib/
├── core/
│   ├── di/
│   │   └── injection_container.dart      # Dependency injection setup
│   ├── error/
│   │   └── failures.dart                 # Error handling
│   ├── network/
│   │   └── api_client.dart               # HTTP client configuration
│   └── app_colors.dart                   # App-wide color constants
│
├── models/
│   ├── banner_item.dart                  # Banner data models
│   ├── category_item.dart                # Category data models
│   ├── popular_foods.dart                # Food data models
│   ├── campaign.dart                     # Campaign data models
│   ├── restaurant.dart                   # Restaurant data models
│   └── config.dart                       # App configuration models
│
├── features/
│   ├── banner/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── banner_remote_data_source.dart
│   │   │   └── repositories/
│   │   │       └── banner_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── repositories/
│   │   │   │   └── banner_repository.dart
│   │   │   └── usecases/
│   │   │       └── get_banners.dart
│   │   └── presentation/
│   │       └── bloc/
│   │           ├── banner_bloc.dart
│   │           ├── banner_event.dart
│   │           └── banner_state.dart
│   │
│   ├── category/                         # Similar structure
│   ├── popular_food/                     # Similar structure
│   ├── campaign/                         # Similar structure
│   ├── restaurant/                       # Similar structure
│   ├── config/                           # Similar structure
│   │
│   └── home/
│       └── presentation/
│           ├── pages/
│           │   └── home_page.dart
│           └── widgets/
│               ├── address_widget.dart
│               ├── search_bar_widget.dart
│               ├── banner_carousel_widget.dart
│               ├── categories_widget.dart
│               ├── popular_foods_widget.dart
│               ├── campaign_section_widget.dart
│               ├── restaurant_list_widget.dart
│               ├── section_header_widget.dart
│               └── custom_bottom_nav_bar.dart
│
└── main.dart                             # App entry point
```

### Architecture Layers

#### 1. **Data Layer**
- **Data Sources**: Handle API calls and data fetching
- **Repositories Implementation**: Implement domain repository interfaces
- **Models**: Data transfer objects (DTOs)

#### 2. **Domain Layer**
- **Repositories**: Abstract interfaces for data operations
- **Use Cases**: Business logic for specific features
- **Entities**: Core business models

#### 3. **Presentation Layer**
- **BLoC**: State management (Events, States, BLoC)
- **Pages**: Screen-level widgets
- **Widgets**: Reusable UI components

## 🛠️ Technologies & Packages

### Core Dependencies
```yaml
flutter_bloc: ^8.1.6          # State management
equatable: ^2.0.5             # Value equality
get_it: ^8.0.2                # Dependency injection
dio: ^5.9.0                   # HTTP client
```

### UI Dependencies
```yaml
flutter_screenutil: ^5.9.3    # Responsive design
cached_network_image: ^3.4.1  # Image caching
carousel_slider: ^5.1.1       # Banner carousel
google_fonts: ^6.3.2          # Custom fonts
```

## 🚀 Getting Started

### Quick Start (5 minutes)
Want to get started quickly? Check out our [⚡ Quick Start Guide](QUICKSTART.md)

### Detailed Installation
For step-by-step installation instructions, troubleshooting, and platform-specific setup, see our [📦 Installation Guide](INSTALLATION.md)

### Prerequisites
- Flutter SDK (3.9.0 or higher)
- Dart SDK (3.9.0 or higher)
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Basic Installation

1. **Clone the repository**
```bash
git clone https://github.com/your-username/food-delivery-app.git
cd food-delivery-app
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

For detailed instructions, troubleshooting, and platform-specific setup, see [INSTALLATION.md](INSTALLATION.md)

## 🔧 Configuration

### API Configuration
The app connects to the StackFood API:
- **Base URL**: `https://stackfood-admin.6amtech.com/api/v1`
- **Headers**: 
  - Zone ID: `[1]`
  - Latitude: `23.735129`
  - Longitude: `90.425614`

Update these values in `lib/core/network/api_client.dart` if needed.

### Design System

#### Colors
```dart
Primary Green: #00A651
Secondary Navy: #2D3142
Text Primary: #2D3142
Text Secondary: #9E9E9E
Background: #FEFEFE
```

#### Responsive Design
The app uses `flutter_screenutil` with a base design size of **375x812** (iPhone 11 Pro).

## 📦 Features Breakdown

### 1. Banner Carousel
- Auto-sliding banners (3-second interval)
- Manual swipe support
- Green dot indicators showing current slide
- Cached images for performance
- Error handling with placeholder

### 2. Categories
- Horizontal scrollable list
- Circular category icons
- Category names below icons
- Responsive sizing

### 3. Popular Food Nearby
- Horizontal card list
- Food image, name, restaurant name
- Star rating (green) and price display
- Rounded card design with shadow

### 4. Food Campaign
- Horizontal card list
- Discount badge on images
- 5-star rating display
- Original and discounted price
- Add to cart button

### 5. Restaurant List
- Vertical scrollable list
- Infinite scroll with pagination
- Restaurant image, name, food name
- 5-star rating and price
- Favorite and add buttons

### 6. Custom Bottom Navigation
- 4 navigation items (Home, Favorites, Orders, Menu)
- Floating green cart button in center
- Active/inactive state colors
- Responsive sizing

## 🎨 UI Components

### Reusable Widgets
- `AddressWidget`: Displays user address with notification
- `SearchBarWidget`: Search input with icon
- `SectionHeaderWidget`: Section title with "View All" button
- `CustomBottomNavBar`: Custom navigation bar with FAB

### BLoC Pattern Implementation
Each feature follows the BLoC pattern:
```dart
// Event
class LoadBannersEvent extends BannerEvent {}

// State
class BannerLoaded extends BannerState {
  final List<Banner> banners;
}

// BLoC
class BannerBloc extends Bloc<BannerEvent, BannerState> {
  // Handle events and emit states
}
```

## 🔄 State Management Flow

1. **User Action** → Triggers an Event
2. **Event** → Processed by BLoC
3. **BLoC** → Calls Use Case
4. **Use Case** → Calls Repository
5. **Repository** → Calls Data Source (API)
6. **Data Source** → Returns Data
7. **BLoC** → Emits new State
8. **UI** → Rebuilds based on State

## 📱 Responsive Design

The app uses `flutter_screenutil` for responsive sizing:
- `.w` - Width (horizontal spacing, widths)
- `.h` - Height (vertical spacing, heights)
- `.sp` - Font size (text and icons)
- `.r` - Radius (border radius)

Example:
```dart
Container(
  width: 160.w,
  height: 120.h,
  padding: EdgeInsets.all(12.w),
  child: Text('Hello', style: TextStyle(fontSize: 14.sp)),
)
```

## 🧪 Testing

### Run Tests
```bash
flutter test
```

### Test Coverage
```bash
flutter test --coverage
```

## 📝 API Endpoints

### Banners
```
GET /banners
```

### Categories
```
GET /categories
```

### Popular Foods
```
GET /products/popular
```

### Campaigns
```
GET /campaigns/item
```

### Restaurants
```
GET /restaurants/get-restaurants/all?offset=1&limit=10
```

### Config
```
GET /config
```

## 🐛 Error Handling

The app implements comprehensive error handling:
- Network failures
- Server errors
- Data parsing errors
- Loading states
- Empty states

## 🔐 Security

- No sensitive data stored locally
- API calls use HTTPS
- No authentication implemented (public API)

## 📈 Performance Optimizations

- **Image Caching**: Using `cached_network_image`
- **Lazy Loading**: Pagination for restaurant list
- **Efficient Rebuilds**: BLoC pattern prevents unnecessary rebuilds
- **Responsive Design**: Adapts to any screen size

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request


## 👥 Authors

- Your Name - Aman Bin Azad

