# Budget & Time Planner

A comprehensive Flutter application for managing both your time and budget efficiently. Track expenses, plan budgets, schedule tasks, and boost productivity with an all-in-one solution.

## 🚀 Features

### � Budget Management
- **Transaction Tracking**: Record income and expenses with detailed categorization
- **Budget Planning**: Set monthly, weekly, and yearly budget limits for different categories
- **Spending Analytics**: Visual charts showing expense breakdowns and budget progress
- **Budget Alerts**: Get notified when approaching or exceeding budget limits
- **Multiple Categories**: Organize spending with customizable categories
- **Financial Overview**: Real-time balance tracking and spending summaries

### � Schedule & Time Management
- **Calendar View**: Monthly calendar with task scheduling and management
- **Task Management**: Create, edit, and track daily tasks and assignments
- **Pomodoro Timer**: Built-in productivity timer for focused work sessions
- **Schedule Reminders**: Set notifications for important tasks and deadlines
- **Assignment Tracking**: Manage academic or work assignments with due dates
- **Exam Planning**: Track exam schedules and preparation time

### 📊 Analytics & Insights
- **Interactive Charts**: Visual representation of spending patterns with FL Chart
- **Category Breakdown**: Pie charts and bar graphs for expense analysis
- **Progress Tracking**: Monitor budget usage and savings goals progress
- **Monthly Reports**: View detailed monthly financial and productivity summaries
- **Trend Analysis**: Track spending habits over time

### 💡 Productivity Features
- **Savings Goals**: Set and track progress towards financial targets
- **Bill Reminders**: Never miss payments with smart notification system
- **Data Export**: Export financial data to CSV and PDF formats
- **Quick Actions**: Fast entry for common transactions and tasks
- **Dashboard Overview**: At-a-glance view of finances and schedule

### 🎨 User Experience
- **Modern UI**: Clean interface with Material Design 3
- **Dark/Light Themes**: Switch between themes based on preference
- **Responsive Design**: Works seamlessly across different screen sizes
- **Local Storage**: All data stored locally using Hive database
- **Offline First**: Full functionality without internet connection

## 📱 Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| Android | ✅ Full Support | APK available for download |
| Web | ✅ Full Support | Progressive Web App |
| Windows | ✅ Full Support | Desktop application |
| iOS | 🚧 Planned | Future release |
| macOS | 🚧 Planned | Future release |
| Linux | 🚧 Planned | Future release |

## 🛠️ Technology Stack

- **Framework**: Flutter 3.35+ with Dart 3.5+
- **State Management**: Riverpod for reactive state management
- **Local Database**: Hive for fast, local data storage
- **Charts**: FL Chart for beautiful data visualizations
- **Notifications**: Flutter Local Notifications with timezone support
- **UI**: Material Design 3 with custom theming
- **Architecture**: Clean Architecture with provider pattern

## 🏗️ Project Structure

```
lib/
├── models/              # Data models (Transaction, Budget, Schedule)
├── providers/           # State management with Riverpod
├── screens/             # Application screens
├── widgets/             # Reusable UI components
├── services/            # Core services (Hive, Notifications)
└── utils/               # Utilities and themes
```

## � Installation

### For Users
1. Download the APK from releases
2. Install on your Android device
3. Or visit the web version at [your-web-url]

### For Developers
1. Clone the repository
   ```bash
   git clone https://github.com/zeeks024/Budget-Time-Planner-app.git
   ```

2. Install dependencies
   ```bash
   flutter pub get
   ```

3. Run the application
   ```bash
   flutter run
   ```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

**Budget & Time Planner** - Take control of your finances and time with this comprehensive productivity app! 🚀
