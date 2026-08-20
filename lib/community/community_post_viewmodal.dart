// ==================== VIEW MODEL ====================
// viewmodels/community_post_viewmodel.dart

import 'package:flutter/cupertino.dart';

import 'community_post_modale.dart';
import 'community_post_repository.dart';

class PostViewModel extends ChangeNotifier {
  final PostRepository _repository = PostRepository();

  List<PostModel> _posts = [];
  List<PostModel> get posts => _posts;

  List<PostModel> _filteredPosts = [];
  List<PostModel> get filteredPosts => _filteredPosts;

  String _currentFilter = 'Latest';
  String get currentFilter => _currentFilter;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  // Current user ID (in real app, get from auth)
  final String _currentUserId = 'user1';

  void setFilter(String filter) {
    _currentFilter = filter;
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    if (_currentFilter == 'Latest') {
      _filteredPosts = List.from(_posts)
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    } else if (_currentFilter == 'Popular') {
      _filteredPosts = List.from(_posts)
        ..sort((a, b) => b.likes.compareTo(a.likes));
    } else if (_currentFilter == 'Saved') {
      _filteredPosts = _posts.where((post) => post.isSaved).toList();
    } else if (_currentFilter == 'My Posts') {
      _filteredPosts = _posts.where((post) => post.isCurrentUser).toList();
    } else {
      _filteredPosts = List.from(_posts);
    }
    notifyListeners();
  }

  int getUserPostCount() {
    return _posts.where((post) => post.isCurrentUser).length;
  }

  // ==================== CREATE POST ====================
  void createPost(String content) {
    final newPost = PostModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: _currentUserId,
      userName: 'Ahmed Khan', // In real app, get from auth
      userImage: 'A',
      userTrade: 'Mechanical Engineer', // In real app, get from auth
      content: content,
      timestamp: DateTime.now(),
      likes: 0,
      comments: 0,
      shares: 0,
      isLiked: false,
      isSaved: false,
      isCurrentUser: true,
      isEdited: false,
      imageUrl: null,
      likedBy: [],
      commentsList: [],
    );

    _posts.insert(0, newPost);
    _applyFilter();
    notifyListeners();
  }

  // ==================== EDIT POST ====================
  void editPost(String postId, String newContent) {
    final index = _posts.indexWhere((post) => post.id == postId);
    if (index != -1) {
      final post = _posts[index];
      _posts[index] = PostModel(
        id: post.id,
        userId: post.userId,
        userName: post.userName,
        userImage: post.userImage,
        userTrade: post.userTrade,
        content: newContent,
        timestamp: post.timestamp,
        likes: post.likes,
        comments: post.comments,
        shares: post.shares,
        isLiked: post.isLiked,
        isSaved: post.isSaved,
        isCurrentUser: post.isCurrentUser,
        isEdited: true, // Mark as edited
        imageUrl: post.imageUrl,
        likedBy: post.likedBy,
        commentsList: post.commentsList,
      );
      _applyFilter();
      notifyListeners();
    }
  }

  // ==================== DELETE POST ====================
  void deletePost(String postId) {
    _posts.removeWhere((post) => post.id == postId);
    _applyFilter();
    notifyListeners();
  }

  // ==================== LOAD POSTS ====================
  Future<void> loadPosts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _posts = await _repository.getPosts();
      _applyFilter();
    } catch (e) {
      _error = e.toString();
      _posts = [];
      _filteredPosts = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ==================== LIKE / UNLIKE ====================
  Future<void> toggleLike(String postId) async {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;

    final post = _posts[index];
    final newIsLiked = !post.isLiked;

    // Optimistic update
    final newLikedBy = List<String>.from(post.likedBy);
    if (newIsLiked) {
      newLikedBy.add(_currentUserId);
    } else {
      newLikedBy.remove(_currentUserId);
    }

    _posts[index] = post.copyWith(
      isLiked: newIsLiked,
      likes: post.likes + (newIsLiked ? 1 : -1),
      likedBy: newLikedBy,
    );
    _applyFilter();

    try {
      if (newIsLiked) {
        await _repository.likePost(postId);
      } else {
        await _repository.unlikePost(postId);
      }
    } catch (e) {
      // Rollback on error
      _posts[index] = post;
      _applyFilter();
      _error = e.toString();
      notifyListeners();
    }
  }

  // ==================== SAVE / UNSAVE ====================
  Future<void> toggleSave(String postId) async {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;

    final post = _posts[index];
    final newIsSaved = !post.isSaved;

    _posts[index] = post.copyWith(isSaved: newIsSaved);
    _applyFilter();

    try {
      await _repository.savePost(postId);
    } catch (e) {
      _posts[index] = post;
      _applyFilter();
      _error = e.toString();
      notifyListeners();
    }
  }

  // ==================== SHARE ====================
  Future<void> sharePost(String postId) async {
    try {
      await _repository.sharePost(postId);
      final index = _posts.indexWhere((p) => p.id == postId);
      if (index != -1) {
        _posts[index] = _posts[index].copyWith(shares: _posts[index].shares + 1);
        _applyFilter();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // ==================== ADD COMMENT ====================
  Future<void> addComment(String postId, String content) async {
    try {
      await _repository.addComment(postId, content);
      final index = _posts.indexWhere((p) => p.id == postId);
      if (index != -1) {
        _posts[index] = _posts[index].copyWith(
          comments: _posts[index].comments + 1,
        );
        _applyFilter();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // ==================== ADD REPLY ====================
  Future<void> addReply(String commentId, String content, {String? replyToUser}) async {
    try {
      await _repository.addReply(commentId, content, replyToUser: replyToUser);
      await loadPosts();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // ==================== LIKE COMMENT ====================
  Future<void> likeComment(String commentId) async {
    try {
      await _repository.likeComment(commentId);
      await loadPosts();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}