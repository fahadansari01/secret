// ==================== REPOSITORY ====================
// repositories/post_repository.dart



import 'community_post_modale.dart';

class PostRepository {
  Future<List<PostModel>> getPosts() async {
    // TODO: Replace with actual API call
    return _getDummyPosts();
  }

  Future<PostModel> getPostDetails(String id) async {
    // TODO: Replace with actual API call
    final all = _getDummyPosts();
    return all.firstWhere((post) => post.id == id);
  }

  Future<void> likePost(String postId) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> unlikePost(String postId) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> sharePost(String postId) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> savePost(String postId) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> addComment(String postId, String content) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> addReply(String commentId, String content, {String? replyToUser}) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> likeComment(String commentId) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 300));
  }

  List<PostModel> _getDummyPosts() {
    final currentUser = 'current_user_id';

    return [
      PostModel(
        id: '1',
        userId: 'user1',
        userName: 'Ahmed Khan',
        userImage: 'A',
        userTrade: 'Mechanical Engineer',
        content:
        'Just got my visa approved for Saudi Arabia! Excited to start my new journey. Thanks to Gulf Connect for the support! 🇸🇦✈️',
        imageUrl: 'https://picsum.photos/400/300?random=1',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        likes: 45,
        comments: 12,
        shares: 8,
        isLiked: false,
        isSaved: false,
        likedBy: ['user2', 'user3', 'user4', 'user5'],
        commentsList: [
          CommentModel(
            id: 'c1',
            userId: 'user2',
            userName: 'Priya Sharma',
            userImage: 'P',
            content: 'Congratulations Ahmed! So happy for you! 🎉',
            timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
            likes: 5,
            isLiked: false,
            replies: [
              ReplyModel(
                id: 'r1',
                userId: 'user1',
                userName: 'Ahmed Khan',
                userImage: 'A',
                content: 'Thank you Priya! 🙏',
                timestamp: DateTime.now().subtract(const Duration(hours: 1)),
                likes: 2,
                isLiked: false,
                replyToUser: 'Priya Sharma',
              ),
            ],
            replyCount: 1,
          ),
          CommentModel(
            id: 'c2',
            userId: 'user3',
            userName: 'Mohammed Ali',
            userImage: 'M',
            content: 'Mashallah! Can you share more about the visa process?',
            timestamp: DateTime.now().subtract(const Duration(hours: 1)),
            likes: 3,
            isLiked: true,
            replies: [],
            replyCount: 0,
          ),
        ],
      ),
      PostModel(
        id: '2',
        userId: 'user4',
        userName: 'Sneha Patel',
        userImage: 'S',
        userTrade: 'Registered Nurse',
        content:
        'I am looking for nurses for a hospital in Abu Dhabi. 3+ years experience required. Great salary and benefits! DM me for details. 🏥',
        timestamp: DateTime.now().subtract(const Duration(hours: 4)),
        likes: 34,
        comments: 19,
        shares: 42,
        isLiked: true,
        isSaved: true,
        likedBy: ['user1', 'user2', 'user5', 'user6', 'user7', 'user8'],
        commentsList: [
          CommentModel(
            id: 'c3',
            userId: 'user5',
            userName: 'Rahul Singh',
            userImage: 'R',
            content: 'I know someone who might be interested. Can you share the contact details?',
            timestamp: DateTime.now().subtract(const Duration(hours: 3)),
            likes: 4,
            isLiked: false,
            replies: [
              ReplyModel(
                id: 'r2',
                userId: 'user4',
                userName: 'Sneha Patel',
                userImage: 'S',
                content: 'Sure! Please check your DM.',
                timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: 30)),
                likes: 1,
                isLiked: false,
                replyToUser: 'Rahul Singh',
              ),
              ReplyModel(
                id: 'r3',
                userId: 'user6',
                userName: 'Maria Fernandes',
                userImage: 'M',
                content: 'I am interested! Can you share more details?',
                timestamp: DateTime.now().subtract(const Duration(hours: 2)),
                likes: 3,
                isLiked: false,
                replyToUser: null,
              ),
            ],
            replyCount: 2,
          ),
          CommentModel(
            id: 'c4',
            userId: 'user7',
            userName: 'David Thomas',
            userImage: 'D',
            content: 'Great opportunity! I\'ll share with my network.',
            timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: 30)),
            likes: 2,
            isLiked: false,
            replies: [],
            replyCount: 0,
          ),
        ],
      ),
      PostModel(
        id: '3',
        userId: 'user8',
        userName: 'Mohammed Ali',
        userImage: 'M',
        userTrade: 'Project Manager',
        content:
        'Sharing my experience with the visa process for Qatar. It was smooth and well-guided. Feel free to ask any questions! 🇶🇦 #QatarVisa',
        imageUrl: 'https://picsum.photos/400/300?random=2',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        likes: 67,
        comments: 28,
        shares: 15,
        isLiked: false,
        isSaved: false,
        likedBy: ['user1', 'user2', 'user4', 'user5', 'user9', 'user10', 'user11'],
        commentsList: [
          CommentModel(
            id: 'c5',
            userId: 'user9',
            userName: 'Fatima Al-Hassan',
            userImage: 'F',
            content: 'Very helpful! How long did the process take?',
            timestamp: DateTime.now().subtract(const Duration(hours: 20)),
            likes: 8,
            isLiked: true,
            replies: [
              ReplyModel(
                id: 'r4',
                userId: 'user8',
                userName: 'Mohammed Ali',
                userImage: 'M',
                content: 'The entire process took about 3 weeks from start to finish.',
                timestamp: DateTime.now().subtract(const Duration(hours: 19)),
                likes: 5,
                isLiked: false,
                replyToUser: 'Fatima Al-Hassan',
              ),
              ReplyModel(
                id: 'r5',
                userId: 'user10',
                userName: 'Yusuf Abdullah',
                userImage: 'Y',
                content: 'I had a similar experience. Very efficient process.',
                timestamp: DateTime.now().subtract(const Duration(hours: 18)),
                likes: 3,
                isLiked: false,
                replyToUser: null,
              ),
            ],
            replyCount: 2,
          ),
          CommentModel(
            id: 'c6',
            userId: 'user11',
            userName: 'Zara Ahmed',
            userImage: 'Z',
            content: 'This gives me confidence. I\'m planning to apply soon.',
            timestamp: DateTime.now().subtract(const Duration(hours: 17)),
            likes: 4,
            isLiked: false,
            replies: [],
            replyCount: 0,
          ),
        ],
      ),
      PostModel(
        id: '4',
        userId: 'user12',
        userName: 'Rahul Singh',
        userImage: 'R',
        userTrade: 'Accountant',
        content:
        'Just completed my first week at Gulf Accounting LLC. Amazing work culture and great team! Highly recommend applying if you\'re in accounting. 💼',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        likes: 23,
        comments: 15,
        shares: 5,
        isLiked: false,
        isSaved: false,
        likedBy: ['user3', 'user4', 'user5'],
        commentsList: [
          CommentModel(
            id: 'c7',
            userId: 'user13',
            userName: 'Ananya Reddy',
            userImage: 'A',
            content: 'That\'s great to hear! What\'s the interview process like?',
            timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 20)),
            likes: 3,
            isLiked: false,
            replies: [
              ReplyModel(
                id: 'r6',
                userId: 'user12',
                userName: 'Rahul Singh',
                userImage: 'R',
                content: 'It was 3 rounds - HR, Technical, and Final. All were well organized.',
                timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 19)),
                likes: 4,
                isLiked: false,
                replyToUser: 'Ananya Reddy',
              ),
            ],
            replyCount: 1,
          ),
        ],
      ),
    ];
  }
}