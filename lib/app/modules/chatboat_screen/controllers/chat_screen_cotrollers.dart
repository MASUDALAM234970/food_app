import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../data/models/message.dart';

class CustomerSupportController extends GetxController {
  final TextEditingController messageController = TextEditingController();
  final RxList<MessageModel> messages = <MessageModel>[].obs;
  final RxBool isTyping = false.obs;

  // NEW: scroll controller
  final ScrollController scrollController = ScrollController();

  Timer? _debounceTimer;
  Timer? _timeUpdateTimer;

  @override
  void onInit() {
    super.onInit();
    _initializeChat();
    _startTimeUpdateTimer();

    // Auto-scroll whenever messages change
    ever<List<MessageModel>>(messages, (_) => scrollToBottom());
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose(); // NEW: dispose
    _debounceTimer?.cancel();
    _timeUpdateTimer?.cancel();
    super.onClose();
  }

  void _initializeChat() {
    messages.add(
      MessageModel(
        id: '1',
        text: 'Hi, how can I help you?',
        isUser: false,
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
    );
    // Ensure initial scroll to bottom
    WidgetsBinding.instance.addPostFrameCallback((_) => scrollToBottom());
  }

  void _startTimeUpdateTimer() {
    _timeUpdateTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      for (var message in messages) {
        message.updateTimeAgo();
      }
    });
  }

  void sendMessage() {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    final userMessage = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
      userAvatar: 'assets/images/chat_girls.png',
    );

    messages.add(userMessage);
    messageController.clear();

    // Scroll after sending
    scrollToBottom();

    _simulateSupportResponse(userMessage.text);
  }

  void _simulateSupportResponse(String userMessage) {
    isTyping.value = true;

    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(seconds: 2), () {
      isTyping.value = false;
      final response = _generateResponse(userMessage);

      messages.add(
        MessageModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: response,
          isUser: false,
          timestamp: DateTime.now(),
        ),
      );

      // Scroll after support reply
      scrollToBottom();
    });
  }

  String _generateResponse(String userMessage) {
    final lower = userMessage.toLowerCase();

    if (lower.contains('order')) {
      return "Your order will arrive in 25 minutes.";
    }
    if (lower.contains('ok')) {
      return "Thank you Dear.";
    }
    if (lower.contains('sure')) {
      return "It’ll get 25 minutes to arrive to your address";
    }
    return "Hi, how can I help you?!";
  }

  // NEW: Smooth scroll to bottom
  void scrollToBottom() {
    if (!scrollController.hasClients) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) return;
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }
}
