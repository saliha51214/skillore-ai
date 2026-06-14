import 'package:flutter/material.dart';

class AIAgentScreen extends StatefulWidget {
  @override
  _AIAgentScreenState createState() => _AIAgentScreenState();
}

class _AIAgentScreenState extends State<AIAgentScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _addBotMessage("👋 Assalam-o-Alaikum! I'm your AI Assistant. Ask me anything — skills, career, education, or just chat! 😊");
  }

  void _addBotMessage(String text) {
    setState(() => _messages.add({'text': text, 'isUser': false}));
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;
    String userMessage = _messageController.text.trim();
    setState(() {
      _messages.add({'text': userMessage, 'isUser': true});
      _isTyping = true;
    });
    _messageController.clear();

    Future.delayed(Duration(milliseconds: 800), () {
      setState(() => _isTyping = false);
      _generateAIResponse(userMessage);
    });
  }

  void _generateAIResponse(String message) {
    String response = '';
    String lowerMsg = message.toLowerCase();

    // ========== GREETINGS ==========
    if (lowerMsg.contains('hello') || lowerMsg.contains('hi') || lowerMsg.contains('hey') || lowerMsg.contains('salam') || lowerMsg.contains('assalam')) {
      response = "Walaikum Assalam! 😊 How are you? How can I help you today?";

    // ========== HOW ARE YOU ==========
    } else if (lowerMsg.contains('how are you') || lowerMsg.contains('kya haal')) {
      response = "I'm great, Alhamdulillah! Ready to help you learn! 😊";

    // ========== THANKS ==========
    } else if (lowerMsg.contains('thank') || lowerMsg.contains('shukriya')) {
      response = "You're welcome! 🤗 Keep learning! 🚀";

    // ========== APP FEATURES ==========
    } else if (lowerMsg.contains('feature') || lowerMsg.contains('what can you do') || lowerMsg.contains('help')) {
      response = "📱 **I can help you with:**\n🔍 Find skill teachers\n💡 Suggest skills to learn\n📊 Track your progress\n🎓 Career guidance\n🪙 SkillCoins system\n🤝 Match with teachers\n\nJust ask me anything! 😊";

    // ========== FIND TEACHER ==========
    } else if (lowerMsg.contains('find') || lowerMsg.contains('teacher')) {
      response = "🎯 **Top Matches:**\n📱 Flutter Dev - 45 teachers\n🎨 Graphic Design - 89 teachers\n🐍 Python - 120 teachers\n📊 Excel - 67 teachers\n\nWant me to connect you?";

    // ========== SKILLS ==========
    } else if (lowerMsg.contains('skill') || lowerMsg.contains('learn')) {
      response = "💡 **Trending Skills 2026:**\n🤖 AI/ML\n📱 Flutter Dev\n🎨 UI/UX Design\n📊 Data Science\n🐍 Python\n\nWhat interests you?";

    // ========== DEGREE / CAREER ==========
    } else if (lowerMsg.contains('degree') || lowerMsg.contains('career') || lowerMsg.contains('job') || lowerMsg.contains('study')) {
      response = "🎓 Skills matter more than degrees in 2026!\n\n💼 **Top Careers:**\n• Software Developer\n• UI/UX Designer\n• Data Analyst\n• AI Specialist\n\n📚 Build projects to showcase your skills! What field interests you?";

    // ========== COINS ==========
    } else if (lowerMsg.contains('coin') || lowerMsg.contains('earn') || lowerMsg.contains('balance')) {
      response = "🪙 **Your Balance: 450 SkillCoins**\n💰 Earn by teaching\n🎁 Use for premium features\n🔥 Maintain daily streaks!\n\nKeep going! 🎉";

    // ========== PROGRESS ==========
    } else if (lowerMsg.contains('progress') || lowerMsg.contains('status')) {
      response = "📊 **Your Progress:**\n🪙 Coins: 450\n⭐ Rating: 4.8\n📚 Sessions: 23\n🔥 Streak: 5 days\n\nTop 10% learner! 🎉";

    // ========== JOKE ==========
    } else if (lowerMsg.contains('joke') || lowerMsg.contains('funny')) {
      response = "😂 Why do programmers prefer dark mode?\n\nBecause light attracts bugs! 🐛😄";

    // ========== BYE ==========
    } else if (lowerMsg.contains('bye') || lowerMsg.contains('allah hafiz')) {
      response = "Allah Hafiz! 👋 Take care, keep learning! 💜";

    // ========== DEFAULT ==========
    } else {
      response = "😊 I'm here to help with:\n• Finding teachers\n• Learning new skills\n• Career advice\n• App features\n\nAsk me anything specific!";
    }
    _addBotMessage(response);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF6C63FF), foregroundColor: Colors.white,
        title: Row(children: [
          Container(width: 36, height: 36, decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF20C997), Color(0xFF00BFA5)]), shape: BoxShape.circle), child: Center(child: Text('🤖', style: TextStyle(fontSize: 18)))),
          SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('AI Assistant', style: TextStyle(fontSize: 16)), Text('● Online', style: TextStyle(fontSize: 11, color: Colors.greenAccent))]),
        ]),
      ),
      body: Column(children: [
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: _messages.length + (_isTyping ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == _messages.length && _isTyping) {
                return Align(alignment: Alignment.centerLeft, child: Container(margin: EdgeInsets.only(bottom: 12), padding: EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: Text('🤖 Typing...', style: TextStyle(color: Colors.grey))));
              }
              final msg = _messages[index];
              final isUser = msg['isUser'];
              return Align(
                alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: EdgeInsets.only(bottom: 12, left: isUser ? 50 : 0, right: isUser ? 0 : 50),
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    gradient: isUser ? LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF8B83FF)]) : null,
                    color: isUser ? null : Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18), bottomLeft: isUser ? Radius.circular(18) : Radius.circular(4), bottomRight: isUser ? Radius.circular(4) : Radius.circular(18)),
                  ),
                  child: Text(msg['text'], style: TextStyle(color: isUser ? Colors.white : Color(0xFF1A1A2E), fontSize: 14, height: 1.5)),
                ),
              );
            },
          ),
        ),
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, -2))]),
          child: Row(children: [
            Expanded(child: TextField(controller: _messageController, decoration: InputDecoration(hintText: 'Ask me anything...', filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none), contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10)))),
            SizedBox(width: 8),
            Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF8B83FF)]), shape: BoxShape.circle), child: IconButton(icon: Icon(Icons.send_rounded, color: Colors.white, size: 20), onPressed: _sendMessage)),
          ]),
        ),
      ]),
    );
  }
}