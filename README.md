# Budget & Time Planner - Flutter Application

A comprehensive multi-platform application for managing both your time and budget efficiently. Built with Flutter for seamless cross-platform experience across mobile, desktop, and web.

## 🚀 Features

### 📅 Time Planning
- **Calendar Integration**: Daily, weekly, and monthly view with intuitive scheduling
- **Task Management**: Comprehensive to-do lists with status tracking (pending, in-progress, completed)
- **Smart Reminders**: Customizable notifications with recurring event support
- **Priority System**: Organize tasks by urgency (low, medium, high, urgent)
- **Time Tracking**: Built-in timer for productivity analysis
- **Recurring Tasks**: Automated task generation for repeating activities

### 💰 Budget Management
- **Transaction Tracking**: Easy income and expense recording with categories
- **Multi-Wallet Support**: Manage cash, bank accounts, credit cards, and digital wallets
- **Category System**: Organized spending with customizable categories and subcategories
- **Recurring Transactions**: Automated handling of regular income/expenses
- **Budget Limits**: Set and monitor spending limits with smart alerts
- **Financial Goals**: Track progress towards savings and spending targets

### 📊 Reports & Analytics
- **Visual Charts**: Interactive income vs expense graphs with multiple chart types
- **Category Analysis**: Pie charts and breakdowns for spending patterns
- **Productivity Reports**: Time tracking analysis and task completion rates
- **Export Capabilities**: Generate PDF, Excel, and CSV reports
- **Trend Analysis**: Historical data insights and forecasting
- **Custom Date Ranges**: Flexible reporting periods

### ☁️ Sync & Backup
- **Cloud Sync**: Seamless data synchronization across all devices via Firebase
- **Offline Mode**: Full functionality without internet connection
- **Auto Backup**: Scheduled data backups to prevent loss
- **Multi-Device**: Access your data from phone, tablet, desktop, or web
- **Data Export/Import**: Backup and restore capabilities

### 🎨 User Experience
- **Modern UI**: Clean, minimalist interface with Material Design 3
- **Dark/Light Themes**: Automatic and manual theme switching
- **Responsive Design**: Optimized for all screen sizes and orientations
- **Customizable**: Personalize colors, themes, and layout preferences
- **Accessibility**: Full support for screen readers and accessibility features

### 🔐 Security
- **Biometric Authentication**: Fingerprint and Face ID support
- **PIN Protection**: Secure app access with custom PIN
- **Data Encryption**: End-to-end encryption for sensitive information
- **Auto-Lock**: Configurable session timeout for security
- **Secure Backup**: Encrypted cloud storage with Firebase

### 🤖 AI Features (Optional)
- **Smart Predictions**: AI-powered spending forecasts and budget recommendations
- **Expense Categorization**: Automatic transaction categorization
- **Bill Reminders**: Intelligent notifications for recurring payments
- **Spending Insights**: Personalized financial advice and trends
- **Budget Optimization**: AI suggestions for better financial health

## 🏗️ Architecture

### Project Structure
```
lib/
├── core/                 # Core configurations and services
│   ├── config/          # App configurations
│   └── services/        # Core services (auth, database, notifications)
├── data/                # Data layer
│   ├── models/          # Data models (User, Task, Transaction, etc.)
│   └── repositories/    # Data repositories
├── providers/           # State management (Riverpod)
│   ├── auth_provider.dart
│   ├── task_provider.dart
│   ├── finance_provider.dart
│   └── theme_provider.dart
└── presentation/        # UI layer
    ├── screens/         # Application screens
    ├── widgets/         # Reusable UI components
    └── app.dart         # Main application
```

### Technology Stack
- **Framework**: Flutter 3.13+ with Dart 3.1+
- **State Management**: Riverpod 2.4+ with code generation
- **Local Database**: Isar (high-performance local database)
- **Key-Value Storage**: Hive (settings and cache)
- **Cloud Backend**: Firebase (Auth, Firestore, Storage)
- **Charts**: FL Chart for interactive data visualization
- **Notifications**: Flutter Local Notifications with timezone support
- **Authentication**: Firebase Auth + Local Auth (biometrics)
- **Platform Support**: Android, iOS, Web, Windows, macOS, Linux

### Database Schema
#### Core Models
- **User**: Profile, preferences, security settings
- **Task**: Schedule items with reminders and time tracking
- **Transaction**: Financial records with categorization
- **Wallet**: Account management (bank, cash, cards, digital)
- **Budget**: Spending limits and progress tracking
- **Category**: Organized classification system
- **RecurringTransaction**: Automated transaction generation

## 🛠️ Development Setup

### Prerequisites
- Flutter SDK 3.13 or higher
- Dart SDK 3.1 or higher
- Android Studio / VS Code with Flutter extensions
- Node.js (for web deployment)
- Firebase CLI (for cloud features)

### Installation
1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd budget_time_planner
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Firebase setup**
   ```bash
   firebase login
   flutterfire configure
   ```

5. **Run the application**
   ```bash
   # Mobile/Desktop
   flutter run
   
   # Web
   flutter run -d chrome
   
   # Specific platform
   flutter run -d windows
   flutter run -d macos
   flutter run -d linux
   ```

### Platform-Specific Setup

#### Android
- Minimum SDK: 21 (Android 5.0)
- Target SDK: 34 (Android 14)
- Supports biometric authentication and local notifications

#### iOS
- Minimum iOS version: 12.0
- Requires Xcode 14+ for building
- Face ID/Touch ID integration included

#### Web
- Progressive Web App (PWA) support
- Responsive design for all screen sizes
- Service worker for offline functionality

#### Desktop (Windows/macOS/Linux)
- Native window management
- File system access for exports
- Platform-specific UI adaptations

## 📱 Platform Support

| Platform | Status | Features |
|----------|--------|----------|
| Android | ✅ Full | All features including biometrics |
| iOS | ✅ Full | All features including Face/Touch ID |
| Web | ✅ Full | PWA with offline support |
| Windows | ✅ Full | Native desktop experience |
| macOS | ✅ Full | Native desktop experience |
| Linux | ✅ Full | Native desktop experience |

## 🔧 Configuration

### Environment Variables
Create a `.env` file in the root directory:
```
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_API_KEY=your-api-key
FIREBASE_AUTH_DOMAIN=your-auth-domain
```

### Firebase Configuration
1. Create a new Firebase project
2. Enable Authentication (Email/Password, Google)
3. Set up Firestore database
4. Configure Storage for file uploads
5. Add platform-specific configurations

### Build Configuration
- **Debug**: Development with hot reload
- **Profile**: Performance testing build
- **Release**: Production-ready optimized build

## 📋 Roadmap

### Phase 1 - Core Features ✅
- [x] Basic project structure
- [x] Authentication system
- [x] Database models and services
- [x] Core UI components
- [x] State management setup

### Phase 2 - Feature Development
- [ ] Complete task management system
- [ ] Advanced budget tracking
- [ ] Chart and analytics implementation
- [ ] Notification system
- [ ] Sync and backup functionality

### Phase 3 - Enhancement
- [ ] AI-powered features
- [ ] Advanced reporting
- [ ] Widget support
- [ ] Apple Watch / Wear OS integration
- [ ] API for third-party integrations

### Phase 4 - Optimization
- [ ] Performance optimization
- [ ] Advanced security features
- [ ] Accessibility improvements
- [ ] Localization (multiple languages)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📞 Support

For support, email support@budgettimeplanner.com or join our Discord community.

---

**Budget & Time Planner** - Taking control of your time and money, one task and transaction at a time. 🚀