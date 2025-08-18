# WhatsApp Clone - Flutter App

A modern, responsive WhatsApp clone built with Flutter that replicates the core functionality and UI of the popular messaging app.

## 🚀 Features

### Core Functionality
- **Chat List**: View all conversations with last message preview
- **Real-time Messaging**: Send and receive text messages
- **Message Persistence**: Messages are stored and persist across app sessions
- **Search Functionality**: Search chats by name or message content
- **Unread Message Counts**: Visual indicators for unread messages
- **Online Status**: Show user online/offline status
- **Group Chats**: Support for group conversations
- **Message Timestamps**: Display message times in chat list and conversations

### UI/UX Features
- **Material Design**: Modern, clean interface following Material Design principles
- **Dark/Light Theme**: Toggle between dark and light themes
- **Responsive Layout**: Optimized for various screen sizes
- **Smooth Animations**: Animated message bubbles and send button
- **Avatar Support**: Profile pictures for users and groups
- **Status Indicators**: Visual cues for message delivery status

### Technical Features
- **State Management**: Provider pattern for efficient state management
- **Cached Images**: Network images with caching support
- **Responsive Design**: Adaptive layouts for different devices
- **Performance Optimized**: Efficient list rendering and memory management

## 📱 Screenshots
![alt text](1.jpg) ![alt text](2.jpg)
![alt text](search.jpg) ![alt text](dark.mode.jpg)

## 🛠️ Tech Stack

- **Framework**: Flutter 3.x
- **Language**: Dart
- **State Management**: Provider
- **Image Caching**: cached_network_image
- **Architecture**: MVVM with Provider pattern
- **Platform**: Cross-platform (iOS & Android)

## 📋 Prerequisites

Before running this app, make sure you have:

- **Flutter SDK**: 3.0.0 or higher
- **Dart SDK**: 2.17.0 or higher
- **Android Studio** or **VS Code** with Flutter extensions
- **Android SDK** (for Android development)
- **Xcode** (for iOS development, macOS only)
- **Git** for version control

## 🚀 Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/Abdallahm0/chat-ui-app.git
cd whatsapp-clone-flutter
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run the App
```bash
flutter run
```

### 4. Build for Production
```bash
# Android APK
flutter build apk --release

# iOS (macOS only)
flutter build ios --release
```

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── chat.dart            # Chat model
│   ├── message.dart         # Message model
│   └── story.dart           # Story model
├── providers/                # State management
│   ├── chat_provider.dart   # Chat and message provider
│   └── theme_provider.dart  # Theme management
├── screens/                  # App screens
│   ├── home_screen.dart     # Main chat list screen
│   ├── chat_screen.dart     # Individual chat screen
│   └── stories_screen.dart  # Stories screen
├── theme/                    # App theming
│   └── app_theme.dart       # Theme constants and colors
└── utils/                    # Utility functions
    └── date_utils.dart      # Date formatting utilities
```

## 🔧 Configuration

### Theme Configuration
The app supports both light and dark themes. Theme settings can be modified in:
- `lib/theme/app_theme.dart` - Theme constants and colors
- `lib/providers/theme_provider.dart` - Theme switching logic

### Chat Configuration
Default chat data and messages can be customized in:
- `lib/providers/chat_provider.dart` - Chat initialization and management

## 📖 Usage

### Navigating the App
1. **Home Screen**: View all chats, search, and access settings
2. **Chat Screen**: Send and receive messages in individual conversations
3. **Stories Screen**: View and interact with user stories
4. **Settings**: Access theme toggle and other app preferences

### Sending Messages
1. Tap on any chat to open the conversation
2. Type your message in the input field at the bottom
3. Tap the send button (paper plane icon) to send the message
4. Messages appear instantly and persist across app sessions

### Searching Chats
1. Use the search bar at the top of the chat list
2. Type the name of a contact or part of a message
3. Results filter in real-time as you type

## 🎨 Customization

### Adding New Features
- **New Message Types**: Extend the `MessageType` enum in `message.dart`
- **Additional Chat Features**: Modify the `Chat` model in `chat.dart`
- **UI Components**: Add new widgets in the `screens/` directory

### Styling
- **Colors**: Update color schemes in `app_theme.dart`
- **Typography**: Modify text styles in theme files
- **Layouts**: Adjust spacing and sizing in screen files

## 🐛 Troubleshooting

### Common Issues

#### App Won't Start
- Ensure Flutter SDK is properly installed
- Run `flutter doctor` to check for issues
- Clear build cache: `flutter clean && flutter pub get`

#### Messages Not Appearing
- Check console for debug output
- Verify message provider initialization
- Ensure proper state management setup

#### UI Rendering Issues
- Check device compatibility
- Verify theme configuration
- Clear app cache and restart

### Debug Mode
The app includes comprehensive debug logging. Check the console output for:
- Message creation and storage
- Chat initialization
- UI rendering details

## 🤝 Contributing

We welcome contributions! Here's how you can help:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/AmazingFeature`)
3. **Commit** your changes (`git commit -m 'Add some AmazingFeature'`)
4. **Push** to the branch (`git push origin feature/AmazingFeature`)
5. **Open** a Pull Request

### Contribution Guidelines
- Follow Flutter coding conventions
- Add proper documentation for new features
- Include tests for new functionality
- Ensure code passes linting checks

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Flutter Team** for the amazing framework
- **WhatsApp** for the UI/UX inspiration
- **Open Source Community** for various packages and tools

## 📞 Support

If you encounter any issues or have questions:

- **Create an Issue** on GitHub
- **Check the Wiki** for detailed documentation
- **Review the Code** for implementation details

## 🔮 Roadmap

### Planned Features
- [ ] Voice messages support
- [ ] File sharing capabilities
- [ ] Push notifications
- [ ] User authentication
- [ ] Real-time backend integration
- [ ] Video calling
- [ ] Message encryption
- [ ] Multi-language support

### Current Development
- [x] Basic chat functionality
- [x] Message persistence
- [x] Search functionality
- [x] Theme switching
- [x] Responsive design
- [x] Group chat support

---




