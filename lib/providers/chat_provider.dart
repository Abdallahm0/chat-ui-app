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
    print('=== Starting _initializeDummyData ===');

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

    print('Created ${_chats.length} chats');
    for (var chat in _chats) {
      print('  Chat: ${chat.name} (ID: ${chat.id})');
    }

    // Initialize dummy messages for all chats
    _messages = [];

    // Messages for chat 1 (John Doe)
    _messages.add(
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
    );

    _messages.add(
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
    );

    _messages.add(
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
    );

    _messages.add(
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
    );

    _messages.add(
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
    );

    print('Added 5 messages for chat 1');

    // Messages for chat 2 (Jane Smith)
    _messages.add(
      Message(
        id: '6',
        chatId: '2',
        senderId: '2',
        content: 'Hi there!',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        status: MessageStatus.read,
        isFromMe: false,
      ),
    );

    _messages.add(
      Message(
        id: '7',
        chatId: '2',
        senderId: '1',
        content: 'Hello! How can I help you?',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(
          const Duration(hours: 1, minutes: 55),
        ),
        status: MessageStatus.read,
        isFromMe: true,
      ),
    );

    _messages.add(
      Message(
        id: '8',
        chatId: '2',
        senderId: '2',
        content: 'Meeting at 3 PM tomorrow',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        status: MessageStatus.read,
        isFromMe: false,
      ),
    );

    print('Added 3 messages for chat 2');

    // Messages for chat 3 (Work Group)
    _messages.add(
      Message(
        id: '9',
        chatId: '3',
        senderId: '3',
        content: 'Good morning team!',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 4)),
        status: MessageStatus.read,
        isFromMe: false,
      ),
    );

    _messages.add(
      Message(
        id: '10',
        chatId: '3',
        senderId: '4',
        content: 'Morning!',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(
          const Duration(hours: 3, minutes: 30),
        ),
        status: MessageStatus.read,
        isFromMe: false,
      ),
    );

    _messages.add(
      Message(
        id: '11',
        chatId: '3',
        senderId: '5',
        content: 'Alice: Project deadline updated',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        status: MessageStatus.read,
        isFromMe: false,
      ),
    );

    print('Added 3 messages for chat 3');

    // Messages for chat 4 (Mom)
    _messages.add(
      Message(
        id: '12',
        chatId: '4',
        senderId: '4',
        content: 'Hi sweetie!',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
        status: MessageStatus.read,
        isFromMe: false,
      ),
    );

    _messages.add(
      Message(
        id: '13',
        chatId: '4',
        senderId: '1',
        content: 'Hi Mom!',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 1)),
        status: MessageStatus.read,
        isFromMe: true,
      ),
    );

    _messages.add(
      Message(
        id: '14',
        chatId: '4',
        senderId: '4',
        content: 'Call me when you get home',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        status: MessageStatus.read,
        isFromMe: false,
      ),
    );

    print('Added 3 messages for chat 4');

    // Messages for chat 5 (David Wilson)
    _messages.add(
      Message(
        id: '15',
        chatId: '5',
        senderId: '5',
        content: 'Hey, I need some help with the project',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(days: 2, hours: 3)),
        status: MessageStatus.read,
        isFromMe: false,
      ),
    );

    _messages.add(
      Message(
        id: '16',
        chatId: '5',
        senderId: '1',
        content: 'Sure, what do you need?',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(days: 2, hours: 2)),
        status: MessageStatus.read,
        isFromMe: true,
      ),
    );

    _messages.add(
      Message(
        id: '17',
        chatId: '5',
        senderId: '5',
        content: 'Thanks for the help!',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        status: MessageStatus.read,
        isFromMe: false,
      ),
    );

    print('Added 3 messages for chat 5');
    print('Total messages created: ${_messages.length}');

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

    // Debug logging to verify initialization
    print('ChatProvider initialized with:');
    print('  - ${_chats.length} chats');
    print('  - ${_messages.length} messages');
    print('  - ${_stories.length} stories');

    // Verify messages for each chat
    for (var chat in _chats) {
      final chatMessages = _messages.where((m) => m.chatId == chat.id).toList();
      print(
        '  Chat ${chat.name} (${chat.id}): ${chatMessages.length} messages',
      );
    }

    // Debug all messages
    debugAllMessages();
    print('=== END _initializeDummyData ===');
  }

  void selectChat(Chat chat) {
    _selectedChat = chat;
    notifyListeners();
  }

  void addMessage(Message message) {
    print(
      'Adding message: chatId=${message.chatId}, content="${message.content}"',
    );

    _messages.add(message);
    print('Total messages after adding: ${_messages.length}');

    // Update chat's last message
    final chatIndex = _chats.indexWhere((chat) => chat.id == message.chatId);
    print('Found chat at index: $chatIndex');

    if (chatIndex != -1) {
      _chats[chatIndex] = _chats[chatIndex].copyWith(
        lastMessage: message.content,
        lastMessageTime: message.timestamp,
        unreadCount: message.isFromMe ? 0 : _chats[chatIndex].unreadCount + 1,
      );
      print(
        'Updated chat: ${_chats[chatIndex].name} with last message: ${_chats[chatIndex].lastMessage}',
      );
    } else {
      print('ERROR: Chat with ID ${message.chatId} not found!');
    }

    // Debug: show all messages for this chat
    final chatMessages = _messages
        .where((m) => m.chatId == message.chatId)
        .toList();
    print('Messages for chat ${message.chatId}: ${chatMessages.length}');
    for (var msg in chatMessages) {
      print('  - ${msg.content} (${msg.timestamp})');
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
    print('=== getMessagesForChat called for chatId: $chatId ===');
    print('Total messages in provider: ${_messages.length}');

    // Debug: show all messages first
    print('All messages:');
    for (var i = 0; i < _messages.length; i++) {
      var msg = _messages[i];
      print(
        '  [$i] ID: ${msg.id}, chatId: ${msg.chatId}, content: "${msg.content}"',
      );
    }

    final messages = _messages
        .where((message) => message.chatId == chatId)
        .toList();
    print('Filtered messages for chat $chatId: ${messages.length}');

    // Sort messages by timestamp to ensure proper order
    messages.sort((a, b) => a.timestamp.compareTo(b.timestamp));

    // Debug logging
    print(
      'Final sorted messages for chat $chatId: ${messages.length} messages found',
    );
    for (var msg in messages) {
      print('  - ${msg.content} (${msg.timestamp})');
    }
    print('=== END getMessagesForChat ===');

    return messages;
  }

  // Test method to verify all messages
  void debugAllMessages() {
    print('=== DEBUG: All Messages ===');
    for (var msg in _messages) {
      print(
        'Message ${msg.id}: chatId=${msg.chatId}, content="${msg.content}"',
      );
    }
    print('=== END DEBUG ===');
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
