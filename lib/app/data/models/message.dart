import 'package:get/get.dart';

class MessageModel {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final String? userAvatar;
  final RxString _timeAgo = ''.obs;

  MessageModel({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.userAvatar,
  }) {
    updateTimeAgo(); // Initialize timeAgo
  }

  RxString get timeAgo => _timeAgo;

  void updateTimeAgo() {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      _timeAgo.value = 'Just now';
    } else if (difference.inMinutes < 60) {
      _timeAgo.value = '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      _timeAgo.value = '${difference.inHours} hr ago';
    } else {
      _timeAgo.value = '${difference.inDays} day ago';
    }
  }
}