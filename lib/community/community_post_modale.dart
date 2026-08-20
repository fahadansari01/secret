// ==================== MODELS ====================
// models/post_model.dart

class PostModel {
  final String id;
  final String userId;
  final String userName;
  final String userImage;
  final String userTrade;
  final String content;
  final String? imageUrl;
  final List<String>? imageUrls;
  final DateTime timestamp;
  final int likes;
  final int comments;
  final int shares;
  final bool isLiked;
  final bool isSaved;
  final List<CommentModel> commentsList;
  final List<String> likedBy;
  final bool isCurrentUser;
  final bool isEdited;

  PostModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.userTrade,
    required this.content,
    this.imageUrl,
    this.imageUrls,
    required this.timestamp,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    this.isLiked = false,
    this.isSaved = false,
    this.isCurrentUser = false,
    this.isEdited = false,
    this.commentsList = const [],
    this.likedBy = const [],
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      userImage: json['userImage'] ?? '',
      userTrade: json['userTrade'] ?? '',
      content: json['content'] ?? '',
      imageUrl: json['imageUrl'],
      imageUrls: json['imageUrls'] != null ? List<String>.from(json['imageUrls']) : null,
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      likes: json['likes'] ?? 0,
      comments: json['comments'] ?? 0,
      shares: json['shares'] ?? 0,
      isLiked: json['isLiked'] ?? false,
      isSaved: json['isSaved'] ?? false,
      commentsList: (json['commentsList'] as List? ?? [])
          .map((c) => CommentModel.fromJson(c))
          .toList(),
      likedBy: json['likedBy'] != null ? List<String>.from(json['likedBy']) : [],
    );
  }


  PostModel copyWith({
    String? id,
    String? userId,
    String? userName,
    String? userImage,
    String? userTrade,
    String? content,
    String? imageUrl,
    List<String>? imageUrls,
    DateTime? timestamp,
    int? likes,
    int? comments,
    int? shares,
    bool? isLiked,
    bool? isSaved,
    List<CommentModel>? commentsList,
    List<String>? likedBy,
  }) {
    return PostModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      userTrade: userTrade ?? this.userTrade,
      content: content ?? this.content,
      imageUrl: imageUrl ?? this.imageUrl,
      imageUrls: imageUrls ?? this.imageUrls,
      timestamp: timestamp ?? this.timestamp,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      shares: shares ?? this.shares,
      isLiked: isLiked ?? this.isLiked,
      isSaved: isSaved ?? this.isSaved,
      commentsList: commentsList ?? this.commentsList,
      likedBy: likedBy ?? this.likedBy,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userImage': userImage,
      'userTrade': userTrade,
      'content': content,
      'imageUrl': imageUrl,
      'imageUrls': imageUrls,
      'timestamp': timestamp.toIso8601String(),
      'likes': likes,
      'comments': comments,
      'shares': shares,
      'isLiked': isLiked,
      'isSaved': isSaved,
      'commentsList': commentsList.map((c) => c.toJson()).toList(),
      'likedBy': likedBy,
    };
  }
}

class CommentModel {
  final String id;
  final String userId;
  final String userName;
  final String userImage;
  final String content;
  final DateTime timestamp;
  final int likes;
  final bool isLiked;
  final List<ReplyModel> replies;
  final int replyCount;

  CommentModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.content,
    required this.timestamp,
    this.likes = 0,
    this.isLiked = false,
    this.replies = const [],
    this.replyCount = 0,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      userImage: json['userImage'] ?? '',
      content: json['content'] ?? '',
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      likes: json['likes'] ?? 0,
      isLiked: json['isLiked'] ?? false,
      replies: (json['replies'] as List? ?? [])
          .map((r) => ReplyModel.fromJson(r))
          .toList(),
      replyCount: json['replyCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userImage': userImage,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'likes': likes,
      'isLiked': isLiked,
      'replies': replies.map((r) => r.toJson()).toList(),
      'replyCount': replyCount,
    };
  }
}

class ReplyModel {
  final String id;
  final String userId;
  final String userName;
  final String userImage;
  final String content;
  final DateTime timestamp;
  final int likes;
  final bool isLiked;
  final String? replyToUser;

  ReplyModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.content,
    required this.timestamp,
    this.likes = 0,
    this.isLiked = false,
    this.replyToUser,
  });

  factory ReplyModel.fromJson(Map<String, dynamic> json) {
    return ReplyModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      userImage: json['userImage'] ?? '',
      content: json['content'] ?? '',
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      likes: json['likes'] ?? 0,
      isLiked: json['isLiked'] ?? false,
      replyToUser: json['replyToUser'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userImage': userImage,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'likes': likes,
      'isLiked': isLiked,
      'replyToUser': replyToUser,
    };
  }
}
