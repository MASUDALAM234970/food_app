import 'dart:async';
import 'package:get/get.dart';


import '../../../data/models/message.dart';
import 'package:flutter/material.dart';

class CustomerSupportController extends GetxController {
  final TextEditingController messageController = TextEditingController();
  final RxList<MessageModel> messages = <MessageModel>[].obs;
  final RxBool isTyping = false.obs;
  Timer? _debounceTimer;
  Timer? _timeUpdateTimer;

  @override
  void onInit() {
    super.onInit();
    _initializeChat();
    _startTimeUpdateTimer(); // Start periodic time updates
  }

  @override
  void onClose() {
    messageController.dispose();
    _debounceTimer?.cancel();
    _timeUpdateTimer?.cancel();
    super.onClose();
  }

  void _initializeChat() {
    messages.add(MessageModel(
      id: '1',
      text: 'Hi, how can I help you?',
      isUser: false,
      timestamp: DateTime.now().subtract(Duration(minutes: 5)),
    ));
  }

  void _startTimeUpdateTimer() {
    _timeUpdateTimer = Timer.periodic(Duration(minutes: 1), (timer) {
      for (var message in messages) {
        message.updateTimeAgo();
      }
    });
  }

  void sendMessage() {
    if (messageController.text.trim().isEmpty) return;

    final userMessage = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: messageController.text.trim(),
      isUser: true,
      timestamp: DateTime.now(),
      userAvatar: 'https://via.placeholder.com/40',
    );

    messages.add(userMessage);
    messageController.clear();
    _simulateSupportResponse(userMessage.text);
  }

  void _simulateSupportResponse(String userMessage) {
    isTyping.value = true;

    _debounceTimer?.cancel();
    _debounceTimer = Timer(Duration(seconds: 2), () {
      isTyping.value = false;
      String response = _generateResponse(userMessage);

      messages.add(MessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: response,
        isUser: false,
        timestamp: DateTime.now(),
      ));
    });
  }

  String _generateResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();
    if (lowerMessage.contains('order')) {
      return "Your order will arrive in 25 minutes.";
    } else {
      return "I am here to assist you!";
    }
  }
}