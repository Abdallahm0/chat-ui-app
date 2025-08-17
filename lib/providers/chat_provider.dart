import 'package:flutter/material.dart';
import '../models/chat.dart';
import '../models/message.dart';
import '../models/story.dart';

class ChatProvider extends ChangeNotifier {
  List<Chat> _chats = [];
  List<Message> _messages = [];
  List<Story> _stories = [];
  Chat? _selectedChat;

  List<Chat> get chats => _chats;
  List<Message> get messages => _messages;
  List<Story> get stories => _stories;
  Chat? get selectedChat => _selectedChat;

  ChatProvider() {
    _initializeDummyData();
  }

  void _initializeDummyData() {
    // Initialize dummy chats
    _chats = [
      Chat(
        id: '1',
        name: 'John Doe',
        lastMessage: 'Hey, how are you?',
        lastMessageTime: DateTime.now().subtract(const Duration(minutes: 5)),
        avatarUrl: 'https://picsum.photos/200/200?random=1',
        unreadCount: 2,
        isOnline: true,
      ),
      Chat(
        id: '2',
        name: 'Jane Smith',
        lastMessage: 'Meeting at 3 PM tomorrow',
        lastMessageTime: DateTime.now().subtract(const Duration(hours: 1)),
        avatarUrl: 'https://picsum.photos/200/200?random=2',
        unreadCount: 0,
        isOnline: false,
      ),
      Chat(
        id: '3',
        name: 'Work Group',
        lastMessage: 'Alice: Project deadline updated',
        lastMessageTime: DateTime.now().subtract(const Duration(hours: 3)),
        avatarUrl: 'https://picsum.photos/200/200?random=3',
        unreadCount: 5,
        isGroup: true,
      ),
      Chat(
        id: '4',
        name: 'Mom',
        lastMessage: 'Call me when you get home',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 1)),
        avatarUrl: 'https://picsum.photos/200/200?random=4',
        unreadCount: 0,
        isOnline: false,
      ),
      Chat(
        id: '5',
        name: 'David Wilson',
        lastMessage: 'Thanks for the help!',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 2)),
        avatarUrl: 'https://picsum.photos/200/200?random=5',
        unreadCount: 0,
        isOnline: true,
      ),
    ];

    // Initialize dummy messages for first chat
    _messages = [
      Message(
        id: '1',
        chatId: '1',
        senderId: '2',
        content: 'Hey, how are you?',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        status: MessageStatus.read,
        isFromMe: false,
      ),
      Message(
        id: '2',
        chatId: '1',
        senderId: '1',
        content: 'I\'m good, thanks! How about you?',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
        status: MessageStatus.read,
        isFromMe: true,
      ),
      Message(
        id: '3',
        chatId: '1',
        senderId: '2',
        content: 'Doing great! Want to grab coffee later?',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
        status: MessageStatus.read,
        isFromMe: false,
      ),
      Message(
        id: '4',
        chatId: '1',
        senderId: '1',
        content: 'Sure, that sounds good!',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
        status: MessageStatus.read,
        isFromMe: true,
      ),
      Message(
        id: '5',
        chatId: '1',
        senderId: '2',
        content: 'Perfect! See you at 4 PM',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(minutes: 1)),
        status: MessageStatus.read,
        isFromMe: false,
      ),
    ];

    // Initialize dummy stories
    _stories = [
      Story(
        id: '1',
        userId: '1',
        userName: 'John Doe',
        userAvatarUrl: 'https://picsum.photos/200/200?random=1',
        contentUrl: 'https://picsum.photos/400/600?random=10',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        type: StoryType.image,
      ),
      Story(
        id: '2',
        userId: '2',
        userName: 'Jane Smith',
        userAvatarUrl: 'https://picsum.photos/200/200?random=2',
        contentUrl: 'https://picsum.photos/400/600?random=11',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        type: StoryType.image,
      ),
      Story(
        id: '3',
        userId: '3',
        userName: 'Work Group',
        userAvatarUrl: 'https://picsum.photos/200/200?random=3',
        contentUrl: 'https://picsum.photos/400/600?random=12',
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        type: StoryType.image,
      ),
    ];
  }

  void selectChat(Chat chat) {
    _selectedChat = chat;
    notifyListeners();
  }

  void addMessage(Message message) {
    _messages.add(message);
    
    // Update chat's last message
    final chatIndex = _chats.indexWhere((chat) => chat.id == message.chatId);
    if (chatIndex != -1) {
      _chats[chatIndex] = _chats[chatIndex].copyWith(
        lastMessage: message.content,
        lastMessageTime: message.timestamp,
        unreadCount: message.isFromMe ? 0 : _chats[chatIndex].unreadCount + 1,
      );
    }
    
    notifyListeners();
  }

  void markChatAsRead(String chatId) {
    final chatIndex = _chats.indexWhere((chat) => chat.id == chatId);
    if (chatIndex != -1) {
      _chats[chatIndex] = _chats[chatIndex].copyWith(unreadCount: 0);
      notifyListeners();
    }
  }

  List<Message> getMessagesForChat(String chatId) {
    return _messages.where((message) => message.chatId == chatId).toList();
  }
}

// Extension to add copyWith method to Chat
extension ChatExtension on Chat {
  Chat copyWith({
    String? id,
    String? name,
    String? lastMessage,
    DateTime? lastMessageTime,
    String? avatarUrl,
    int? unreadCount,
    bool? isOnline,
    bool? isGroup,
  }) {
    return Chat(
      id: id ?? this.id,
      name: name ?? this.name,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      unreadCount: unreadCount ?? this.unreadCount,
      isOnline: isOnline ?? this.isOnline,
      isGroup: isGroup ?? this.isGroup,
    );
  }
}
