class Story {
  final String id;
  final String userId;
  final String userName;
  final String userAvatarUrl;
  final String contentUrl;
  final DateTime timestamp;
  final bool isViewed;
  final StoryType type;

  Story({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatarUrl,
    required this.contentUrl,
    required this.timestamp,
    this.isViewed = false,
    required this.type,
  });

  factory Story.fromJson(Map<String, dynamic> json) {
    return Story(
      id: json['id'],
      userId: json['userId'],
      userName: json['userName'],
      userAvatarUrl: json['userAvatarUrl'],
      contentUrl: json['contentUrl'],
      timestamp: DateTime.parse(json['timestamp']),
      isViewed: json['isViewed'] ?? false,
      type: StoryType.values.firstWhere(
        (e) => e.toString() == 'StoryType.${json['type']}',
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userAvatarUrl': userAvatarUrl,
      'contentUrl': contentUrl,
      'timestamp': timestamp.toIso8601String(),
      'isViewed': isViewed,
      'type': type.toString().split('.').last,
    };
  }
}

enum StoryType { image, video, text }
