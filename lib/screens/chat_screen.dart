import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../providers/chat_provider.dart';
import '../models/chat.dart';
import '../models/message.dart';
import '../utils/date_utils.dart' as app_date_utils;
import '../theme/app_theme.dart';

class ChatScreen extends StatefulWidget {
  final Chat chat;

  const ChatScreen({super.key, required this.chat});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with TickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late AnimationController _sendAnimationController;
  late AnimationController _bubbleAnimationController;
  late Animation<double> _sendAnimation;
  late Animation<double> _bubbleAnimation;

  @override
  void initState() {
    super.initState();
    _sendAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _bubbleAnimationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _sendAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _sendAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    _bubbleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _bubbleAnimationController,
        curve: Curves.easeOutBack,
      ),
    );

    // Mark chat as read when entering
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final chatProvider = Provider.of<ChatProvider>(context, listen: false);
      chatProvider.markChatAsRead(widget.chat.id);
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _sendAnimationController.dispose();
    _bubbleAnimationController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    final chatProvider = Provider.of<ChatProvider>(context, listen: false);
    final message = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      chatId: widget.chat.id,
      senderId: '1', // Current user
      content: _messageController.text.trim(),
      type: MessageType.text,
      timestamp: DateTime.now(),
      status: MessageStatus.sent,
      isFromMe: true,
    );

    chatProvider.addMessage(message);
    _messageController.clear();

    // Animate send button
    _sendAnimationController.forward().then((_) {
      _sendAnimationController.reverse();
    });

    // Scroll to bottom
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.appBarColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: CachedNetworkImageProvider(
                widget.chat.avatarUrl,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.chat.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (widget.chat.isOnline)
                    const Text(
                      'online',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.video_call), onPressed: () {}),
          IconButton(icon: const Icon(Icons.call), onPressed: () {}),
          PopupMenuButton<String>(
            onSelected: (value) {},
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'search',
                child: Row(
                  children: [
                    Icon(Icons.search),
                    SizedBox(width: 8),
                    Text('Search'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'more',
                child: Row(
                  children: [
                    Icon(Icons.more_vert),
                    SizedBox(width: 8),
                    Text('More'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages list
          Expanded(
            child: Consumer<ChatProvider>(
              builder: (context, chatProvider, child) {
                final messages = chatProvider.getMessagesForChat(
                  widget.chat.id,
                );

                // Debug logging
                print(
                  'ChatScreen: Opening chat ${widget.chat.name} (${widget.chat.id})',
                );
                print('ChatScreen: Found ${messages.length} messages');

                // Debug: show each message content
                for (var i = 0; i < messages.length; i++) {
                  var msg = messages[i];
                  print(
                    '  Message $i: ID=${msg.id}, Content="${msg.content}", Length=${msg.content.length}',
                  );
                }

                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    return _buildMessageBubble(message, index);
                  },
                );
              },
            ),
          ),
          // Input field
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.emoji_emotions_outlined),
                  onPressed: () {},
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppTheme.darkSurfaceColor
                          : AppTheme.surfaceColor,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: TextField(
                      controller: _messageController,
                      decoration: const InputDecoration(
                        hintText: 'Type a message',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      maxLines: null,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.attach_file),
                  onPressed: () {},
                ),
                const SizedBox(width: 8),
                AnimatedBuilder(
                  animation: _sendAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: 1.0 + (_sendAnimation.value * 0.1),
                      child: FloatingActionButton(
                        onPressed: _sendMessage,
                        backgroundColor: AppTheme.primaryGreen,
                        mini: true,
                        child: const Icon(
                          Icons.send,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Message message, int index) {
    final isFromMe = message.isFromMe;

    // Debug logging to see what's in the message
    print('Building message bubble:');
    print('  - ID: ${message.id}');
    print('  - Content: "${message.content}"');
    print('  - Content length: ${message.content.length}');
    print('  - IsFromMe: $isFromMe');
    print('  - Timestamp: ${message.timestamp}');

    final showTime =
        index == 0 ||
        index > 0 &&
            message.timestamp
                    .difference(
                      Provider.of<ChatProvider>(
                        context,
                        listen: false,
                      ).getMessagesForChat(widget.chat.id)[index - 1].timestamp,
                    )
                    .inMinutes >
                5;

    return Column(
      crossAxisAlignment: isFromMe
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        if (showTime)
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  app_date_utils.DateUtils.formatMessageTime(message.timestamp),
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodySmall?.color,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        AnimatedBuilder(
          animation: _bubbleAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _bubbleAnimation.value,
              child: Container(
                margin: EdgeInsets.only(
                  left: isFromMe ? 64 : 0,
                  right: isFromMe ? 0 : 64,
                  bottom: 8,
                ),
                child: Row(
                  mainAxisAlignment: isFromMe
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (!isFromMe) ...[
                      CircleAvatar(
                        radius: 12,
                        backgroundImage: CachedNetworkImageProvider(
                          widget.chat.avatarUrl,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isFromMe
                              ? AppTheme.chatBubbleGreen
                              : (Theme.of(context).brightness == Brightness.dark
                                    ? AppTheme.darkChatBubbleGray
                                    : AppTheme.chatBubbleGray),
                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(18),
                            topRight: const Radius.circular(18),
                            bottomLeft: Radius.circular(isFromMe ? 18 : 4),
                            bottomRight: Radius.circular(isFromMe ? 4 : 18),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              message.content,
                              style: TextStyle(
                                color: isFromMe
                                    ? Colors.black87
                                    : Theme.of(
                                        context,
                                      ).textTheme.bodyLarge?.color,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  app_date_utils.DateUtils.formatMessageTime(
                                    message.timestamp,
                                  ),
                                  style: TextStyle(
                                    color: isFromMe
                                        ? Colors.black54
                                        : Theme.of(
                                            context,
                                          ).textTheme.bodySmall?.color,
                                    fontSize: 11,
                                  ),
                                ),
                                if (isFromMe) ...[
                                  const SizedBox(width: 4),
                                  Icon(
                                    _getStatusIcon(message.status),
                                    size: 14,
                                    color: isFromMe
                                        ? Colors.black54
                                        : Theme.of(
                                            context,
                                          ).textTheme.bodySmall?.color,
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  IconData _getStatusIcon(MessageStatus status) {
    switch (status) {
      case MessageStatus.sending:
        return Icons.access_time;
      case MessageStatus.sent:
        return Icons.done;
      case MessageStatus.delivered:
        return Icons.done_all;
      case MessageStatus.read:
        return Icons.done_all;
    }
  }
}
