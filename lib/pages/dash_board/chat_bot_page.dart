import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login_sign_up_application/components/common_text_field.dart';
import 'package:login_sign_up_application/components/top_header.dart';
import 'package:login_sign_up_application/theme/app_theme.dart';

// Message model
class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class ChatBotPage extends StatefulWidget {
  const ChatBotPage({super.key});

  @override
  State<ChatBotPage> createState() => _ChatBotPageState();
}

class _ChatBotPageState extends State<ChatBotPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    // Add welcome message
    _addMessage(
      "Hello! I'm your AI assistant. How can I help you today?",
      false,
    );
  }

  void _addMessage(String text, bool isUser) {
    setState(() {
      _messages.add(
        ChatMessage(text: text, isUser: isUser, timestamp: DateTime.now()),
      );
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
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

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    // Add user message
    _addMessage(text, true);
    _messageController.clear();

    // Show typing indicator
    setState(() {
      _isTyping = true;
    });

    // Simulate bot response delay
    Future.delayed(const Duration(milliseconds: 600), () {
      setState(() {
        _isTyping = false;
      });
      _addMessage(_generateBotResponse(text), false);
    });
  }

  String _generateBotResponse(String userMessage) {
    final message = userMessage.toLowerCase();

    // Simple response logic
    if (message.contains('hello') || message.contains('hi')) {
      return "Hello there! Nice to meet you. What would you like to talk about?";
    } else if (message.contains('how are you')) {
      return "I'm doing great, thank you for asking! I'm here and ready to help with any questions you might have.";
    } else if (message.contains('weather')) {
      return "I don't have access to real-time weather data, but you can check your local weather app or website for the most accurate forecast!";
    } else if (message.contains('help')) {
      return "I'm here to help! You can ask me questions about various topics, have a conversation, or just chat. What do you need assistance with?";
    } else if (message.contains('bye') || message.contains('goodbye')) {
      return "Goodbye! It was nice chatting with you. Feel free to come back anytime if you have more questions!";
    } else if (message.contains('time')) {
      return "I can't tell you the exact current time, but you can check your device's clock. Is there anything else I can help you with?";
    } else if (message.contains('joke')) {
      const jokes = [
        "Why don't scientists trust atoms? Because they make up everything!",
        "What do you call a fake noodle? An impasta!",
        "Why did the math book look so sad? Because it had too many problems!",
      ];
      return jokes[DateTime.now().millisecond % jokes.length];
    } else {
      const responses = [
        "That's interesting! Can you tell me more about that?",
        "I understand what you're saying. What else would you like to know?",
        "Thanks for sharing that with me. How can I help you further?",
        "That's a good point. Is there anything specific you'd like to discuss?",
        "I appreciate you telling me that. What other questions do you have?",
      ];
      return responses[DateTime.now().millisecond % responses.length];
    }
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: message.isUser ? AppTheme.mainGreen : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: message.isUser
                  ? AppTheme.mainGreen.withAlpha(100)
                  : Colors.grey.withAlpha(20),
              blurRadius: 4,
              offset: Offset(1, 5),
            ),
          ],
        ),
        child: Text(
          message.text,
          style: TextStyle(
            color: message.isUser ? Colors.white : Colors.black87,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(20),
              blurRadius: 4,
              offset: Offset(1, 5),
            ),
          ],
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Bot is typing",
              style: TextStyle(
                color: Colors.black54,
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(width: 8),
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              // Header
              Row(
                children: [
                  TopHeader(
                    onTap: () {
                      Get.back();
                    },
                  ),
                  Expanded(flex: 3, child: SizedBox()),
                  Column(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Chat bot',
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        'Online',
                        style: GoogleFonts.roboto(
                          fontSize: 12,
                          color: AppTheme.mainGreen,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Expanded(flex: 4, child: SizedBox()),
                ],
              ),

              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: _messages.length + (_isTyping ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == _messages.length && _isTyping) {
                      return _buildTypingIndicator();
                    }
                    return _buildMessageBubble(_messages[index]);
                  },
                ),
              ),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: CommonTextField(
                        controller: _messageController,
                        iconData: Icons.message_rounded,
                        hintText: 'Type a message...',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.mainGreen,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.mainGreen.withAlpha(100),
                          blurRadius: 4,
                          offset: Offset(1, 5),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white),
                      onPressed: _sendMessage,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
