import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'screens/search_screen.dart';
import 'screens/ai_agent_screen.dart';
import 'screens/login_screen.dart';


void main() {
  runApp(SkilloreApp());
}
class SkilloreApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skillore AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF6C63FF),
          primary: Color(0xFF6C63FF),
          secondary: Color(0xFFFFC107),
        ),
        useMaterial3: true,
      ),
      home: SplashScreen(),
    );
  }
}

// ================ SPLASH SCREEN ================
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => OnboardingScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF8B83FF)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 120, height: 120, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)), child: Center(child: Text('🧠', style: TextStyle(fontSize: 50)))),
              SizedBox(height: 24),
              Text('Skillore AI', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800)),
              SizedBox(height: 8),
              Text('Where Skills Meet, People Connect', style: TextStyle(color: Colors.white70, fontSize: 14)),
              SizedBox(height: 40),
              CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}

// ================ ONBOARDING SCREEN ================
class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<Map<String, dynamic>> _pages = [
    {'emoji': '🤝', 'title': 'Exchange Skills', 'desc': 'Teach what you know,\nlearn what you don\'t!\n100% free skill exchange.', 'color': Color(0xFF6C63FF)},
    {'emoji': '🤖', 'title': 'AI-Powered Matching', 'desc': 'Our AI agent finds the\nperfect skill partner that\nmatches your needs.', 'color': Color(0xFF20C997)},
    {'emoji': '🪙', 'title': 'Earn SkillCoins', 'desc': 'The more you contribute,\nthe more you earn! Unlock\npremium features.', 'color': Color(0xFFFFC107)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFF8F9FA), Colors.white], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: SafeArea(
          child: Column(
            children: [
              Align(alignment: Alignment.topRight, child: TextButton(onPressed: () => _goToLogin(context), child: Text('Skip', style: TextStyle(color: Colors.grey, fontSize: 16)))),
              Expanded(
                child: PageView.builder(
                  controller: _pageController, onPageChanged: (i) => setState(() => _currentPage = i), itemCount: _pages.length,
                  itemBuilder: (context, i) {
                    final p = _pages[i];
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 32),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Container(width: 160, height: 160, decoration: BoxDecoration(color: (p['color'] as Color).withOpacity(0.1), shape: BoxShape.circle), child: Center(child: Text(p['emoji'], style: TextStyle(fontSize: 70)))),
                        SizedBox(height: 40),
                        Text(p['title'], style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E)), textAlign: TextAlign.center),
                        SizedBox(height: 16),
                        Text(p['desc'], style: TextStyle(fontSize: 16, color: Colors.grey.shade600, height: 1.6), textAlign: TextAlign.center),
                      ]),
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) => AnimatedContainer(duration: Duration(milliseconds: 300), margin: EdgeInsets.symmetric(horizontal: 5), width: _currentPage == i ? 28 : 10, height: 10, decoration: BoxDecoration(color: _currentPage == i ? _pages[i]['color'] : Colors.grey.shade300, borderRadius: BorderRadius.circular(5))))),
              ),
              Padding(
                padding: EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _currentPage < 2 ? _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut) : _goToLogin(context),
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF6C63FF), foregroundColor: Colors.white, padding: EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                    child: Text(_currentPage == 2 ? 'Get Started' : 'Next', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _goToLogin(BuildContext context) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));
  }
}

// ================ HOME SCREEN (FULLY FUNCTIONAL) ================
class HomeScreen extends StatelessWidget {
  final VoidCallback onConnectNow;
  const HomeScreen({required this.onConnectNow});

  void _showWalletDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(children: [Text('🪙'), SizedBox(width: 8), Text('SkillCoins Wallet')]),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('💰 Balance: 450 SkillCoins', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          SizedBox(height: 16),
          Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Color(0xFFF0EFFF), borderRadius: BorderRadius.circular(12)), child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('📈 Earned this month'), Text('+120', style: TextStyle(color: Colors.green, fontWeight: FontWeight.w700))]),
            SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('💸 Spent this month'), Text('-30', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700))]),
            SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('🎯 Next reward at'), Text('500 coins', style: TextStyle(color: Color(0xFF6C63FF), fontWeight: FontWeight.w700))]),
          ])),
          SizedBox(height: 12),
          Text('🔥 5 day streak! Keep teaching!', style: TextStyle(color: Color(0xFF20C997), fontWeight: FontWeight.w600)),
        ]),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close'))],
      ),
    );
  }

  void _showAISuggestionDetail(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(children: [Text('🤖'), SizedBox(width: 8), Text('AI Match Details')]),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          CircleAvatar(radius: 40, backgroundColor: Color(0xFFE8F5E9), child: Text('🎨', style: TextStyle(fontSize: 35))),
          SizedBox(height: 12),
          Text('Ahmed Khan', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          Text('Graphic Designer', style: TextStyle(color: Color(0xFF20C997), fontSize: 14)),
          SizedBox(height: 16),
          Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('🎨 Logo Design Expert', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
            SizedBox(height: 6),
            Text('⭐ 4.9 Rating • 23 Reviews', style: TextStyle(fontSize: 13)),
            SizedBox(height: 6),
            Text('📚 45+ Students Taught', style: TextStyle(fontSize: 13)),
            SizedBox(height: 6),
            Text('🕐 Available: Evenings', style: TextStyle(fontSize: 13)),
          ])),
          SizedBox(height: 12),
          Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF8B83FF)]), borderRadius: BorderRadius.circular(12)), child: Text('92% Match with you!', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
        ]),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Later')), ElevatedButton(onPressed: () { Navigator.pop(ctx); onConnectNow(); }, style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF20C997)), child: Text('Connect Now →', style: TextStyle(color: Colors.white)))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFF6C63FF), foregroundColor: Colors.white, title: Row(children: [Text('Skillore', style: TextStyle(fontWeight: FontWeight.w800)), Text('AI', style: TextStyle(color: Color(0xFFFFC107), fontWeight: FontWeight.w800))])),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('👋 Assalam-o-Alaikum,', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
          Text('Saliha!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFF6C63FF))),
          SizedBox(height: 16),
          GestureDetector(
            onTap: () => _showWalletDialog(context),
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF8B83FF)]), borderRadius: BorderRadius.circular(20)),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Text('🪙', style: TextStyle(fontSize: 22)), SizedBox(width: 8), Text('450', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800))]), Text('SkillCoins', style: TextStyle(color: Colors.white70, fontSize: 12))]),
                Column(children: [Text('⭐ 4.8', style: TextStyle(color: Color(0xFFFFC107), fontWeight: FontWeight.w700)), Text('Rating', style: TextStyle(color: Colors.white60, fontSize: 10))]),
              ]),
            ),
          ),
          SizedBox(height: 16),
          GestureDetector(
            onTap: () => _showAISuggestionDetail(context),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border(left: BorderSide(color: Color(0xFF20C997), width: 5))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Text('🤖'), SizedBox(width: 8), Text('AI Suggestion', style: TextStyle(color: Color(0xFF20C997), fontWeight: FontWeight.w600))]),
                SizedBox(height: 8),
                Text('🎨 Ahmed is offering Logo Design!'),
                Text('92% Match with you', style: TextStyle(color: Color(0xFF20C997), fontSize: 12)),
                SizedBox(height: 12),
                SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => _showAISuggestionDetail(context), style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF20C997)), child: Text('Connect Now →', style: TextStyle(color: Colors.white)))),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

// ================ CHAT SCREEN ================
class ChatScreen extends StatelessWidget {
  final List<Map<String, dynamic>> _chats = [
    {'name': 'Ahmed Khan', 'msg': '🎨 Sure! Monday 7PM works for me.', 'time': '10:30 AM', 'avatar': 'A', 'unread': 2, 'online': true, 'skill': 'Graphic Design'},
    {'name': 'Sana Ali', 'msg': '☕ Can we reschedule our cooking session?', 'time': 'Yesterday', 'avatar': 'S', 'unread': 1, 'online': false, 'skill': 'Cooking'},
    {'name': 'Bilal Siddiqui', 'msg': '📱 Thanks for the Flutter tips!', 'time': 'Yesterday', 'avatar': 'B', 'unread': 0, 'online': true, 'skill': 'Flutter Dev'},
    {'name': 'AI Assistant', 'msg': '🤖 I found 3 new matches for you!', 'time': 'Monday', 'avatar': '🤖', 'unread': 3, 'online': true, 'skill': 'AI Assistant'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFF6C63FF), foregroundColor: Colors.white, title: Text('Chats')),
      body: ListView.builder(padding: EdgeInsets.all(12), itemCount: _chats.length, itemBuilder: (context, index) {
        final chat = _chats[index];
        return Card(margin: EdgeInsets.only(bottom: 8), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), child: ListTile(
          contentPadding: EdgeInsets.all(12),
          leading: Stack(children: [
            CircleAvatar(radius: 26, backgroundColor: (chat['unread'] > 0) ? Color(0xFF20C997) : Color(0xFFF0EFFF), child: Text(chat['avatar'], style: TextStyle(color: (chat['unread'] > 0) ? Colors.white : Color(0xFF6C63FF), fontWeight: FontWeight.w700, fontSize: 18))),
            if (chat['online']) Positioned(right: 2, bottom: 2, child: Container(width: 12, height: 12, decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)))),
          ]),
          title: Text(chat['name'], style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [SizedBox(height: 4), Text(chat['msg'], style: TextStyle(fontSize: 13, color: Colors.grey.shade600), maxLines: 1), SizedBox(height: 2), Text(chat['skill'], style: TextStyle(fontSize: 11, color: Color(0xFF6C63FF)))]),
          trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(chat['time'], style: TextStyle(fontSize: 11, color: Colors.grey)), if (chat['unread'] > 0) SizedBox(height: 6), if (chat['unread'] > 0) Container(padding: EdgeInsets.all(6), decoration: BoxDecoration(color: Color(0xFF20C997), shape: BoxShape.circle), child: Text('${chat['unread']}', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)))]),
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatDetailScreen(chat: chat))),
        ));
      }),
    );
  }
}

// ================ CHAT DETAIL SCREEN ================
class ChatDetailScreen extends StatefulWidget {
  final Map<String, dynamic> chat;
  const ChatDetailScreen({required this.chat});
  @override
  _ChatDetailScreenState createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _msgController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];

  @override
  void initState() {
    super.initState();
    _messages.addAll([
      {'text': 'Assalam-o-Alaikum! Ready for our session?', 'sender': widget.chat['name'], 'time': '10:30 AM', 'isMe': false},
      {'text': 'Walaikum Assalam! Yes, very excited! 🤩', 'sender': 'Me', 'time': '10:31 AM', 'isMe': true},
      {'text': widget.chat['msg'], 'sender': widget.chat['name'], 'time': widget.chat['time'], 'isMe': false},
    ]);
  }

  void _sendMessage() {
    if (_msgController.text.trim().isEmpty) return;
    setState(() => _messages.add({'text': _msgController.text.trim(), 'sender': 'Me', 'time': 'Now', 'isMe': true}));
    _msgController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFF6C63FF), foregroundColor: Colors.white, title: Row(children: [CircleAvatar(radius: 18, backgroundColor: Colors.white24, child: Text(widget.chat['avatar'], style: TextStyle(color: Colors.white))), SizedBox(width: 10), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.chat['name'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)), Text(widget.chat['skill'], style: TextStyle(fontSize: 11, color: Colors.white70))])])),
      body: Column(children: [
        Expanded(child: ListView.builder(padding: EdgeInsets.all(16), itemCount: _messages.length, itemBuilder: (context, index) {
          final msg = _messages[index]; final isMe = msg['isMe'] == true;
          return Align(alignment: isMe ? Alignment.centerRight : Alignment.centerLeft, child: Container(margin: EdgeInsets.only(bottom: 10, left: isMe ? 60 : 0, right: isMe ? 0 : 60), padding: EdgeInsets.all(14), decoration: BoxDecoration(gradient: isMe ? LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF8B83FF)]) : null, color: isMe ? null : Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18), bottomLeft: isMe ? Radius.circular(18) : Radius.circular(4), bottomRight: isMe ? Radius.circular(4) : Radius.circular(18))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [if (!isMe) Text(msg['sender'] ?? '', style: TextStyle(fontSize: 11, color: Color(0xFF6C63FF), fontWeight: FontWeight.w600)), if (!isMe) SizedBox(height: 4), Text(msg['text'] ?? '', style: TextStyle(color: isMe ? Colors.white : Color(0xFF1A1A2E), fontSize: 14)), SizedBox(height: 4), Text(msg['time'] ?? '', style: TextStyle(fontSize: 10, color: isMe ? Colors.white60 : Colors.grey))])));
        })),
        Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]), child: Row(children: [Expanded(child: TextField(controller: _msgController, decoration: InputDecoration(hintText: 'Type message...', filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none), contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10)))), SizedBox(width: 8), Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF8B83FF)]), shape: BoxShape.circle), child: IconButton(icon: Icon(Icons.send_rounded, color: Colors.white, size: 20), onPressed: _sendMessage))])),
      ]),
    );
  }
}

// ================ HELP & SUPPORT SCREEN ================
class HelpSupportScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFF6C63FF), foregroundColor: Colors.white, title: Text('Help & Support')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Header
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF8B83FF)]), borderRadius: BorderRadius.circular(20)),
            child: Column(children: [
              Icon(Icons.support_agent, color: Colors.white, size: 50),
              SizedBox(height: 12),
              Text('How can we help you?', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
              Text('We are here 24/7 for your support', style: TextStyle(color: Colors.white70, fontSize: 13)),
            ]),
          ),
          SizedBox(height: 20),

          // Quick Links
          Text('📌 Quick Links', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          SizedBox(height: 12),
          _buildHelpCard(Icons.question_answer, 'FAQs', 'Frequently asked questions', () {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('FAQs opened'), backgroundColor: Color(0xFF6C63FF)));
          }),
          _buildHelpCard(Icons.book, 'User Guide', 'Learn how to use Skillore AI', () {
            showDialog(context: context, builder: (ctx) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text('📖 User Guide'), content: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('1. Create your profile', style: TextStyle(fontSize: 14)), SizedBox(height: 6),
              Text('2. Add skills you can teach', style: TextStyle(fontSize: 14)), SizedBox(height: 6),
              Text('3. Browse skills to learn', style: TextStyle(fontSize: 14)), SizedBox(height: 6),
              Text('4. Connect with teachers', style: TextStyle(fontSize: 14)), SizedBox(height: 6),
              Text('5. Earn SkillCoins!', style: TextStyle(fontSize: 14)),
            ]), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Got it!'))]));
          }),
          _buildHelpCard(Icons.videocam, 'Video Tutorials', 'Watch step-by-step guides', () {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Video tutorials coming soon!'), backgroundColor: Color(0xFF20C997)));
          }),
          SizedBox(height: 20),

          // Contact Options
          Text('📞 Contact Us', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          SizedBox(height: 12),
          _buildHelpCard(Icons.email, 'Email Support', 'support@skillore.ai', () {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('📧 support@skillore.ai'), backgroundColor: Color(0xFF6C63FF)));
          }),
          _buildHelpCard(Icons.chat, 'Live Chat', 'Available 24/7', () {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Live chat connected!'), backgroundColor: Color(0xFF20C997)));
          }),
          _buildHelpCard(Icons.call, 'Call Us', '+92 300 1234567', () {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('📞 +92 300 1234567'), backgroundColor: Color(0xFF6C63FF)));
          }),
          SizedBox(height: 20),

          // Report
          Text('⚠️ Report an Issue', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(16)),
            child: Column(children: [
              Text('Found a bug or have a suggestion?', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              SizedBox(height: 12),
              SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Report form opened'), backgroundColor: Color(0xFF6C63FF)));
              }, style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), child: Text('Report Issue', style: TextStyle(color: Colors.white)))),
            ]),
          ),
          SizedBox(height: 30),
        ]),
      ),
    );
  }

  Widget _buildHelpCard(IconData icon, String title, String subtitle, VoidCallback onTap) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: Container(width: 45, height: 45, decoration: BoxDecoration(color: Color(0xFFF0EFFF), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: Color(0xFF6C63FF))),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        subtitle: Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey)),
        trailing: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}

// ================ PROFILE SCREEN ================
// ================ PROFILE SCREEN (FULLY FUNCTIONAL) ================
// ================ PROFILE SCREEN (FINAL) ================
// ================ PROFILE SCREEN (FINAL COMPLETE) ================
class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _name = 'Saliha Altaf';
  String _username = '@saliha_awan';
  int _coins = 450;
  double _rating = 4.8;
  int _sessions = 23;
  int _skillsCount = 5;
  bool _isPremium = false;
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
      if (image != null) {
        setState(() => _profileImage = File(image.path));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('📷 Profile photo updated!'), backgroundColor: Color(0xFF20C997), behavior: SnackBarBehavior.floating),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking image'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF6C63FF), foregroundColor: Colors.white,
        title: Text('Profile'),
        actions: [IconButton(icon: Icon(Icons.edit_outlined), onPressed: () => _showEditProfileDialog(context))],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          SizedBox(height: 20),
          // Profile Picture
          Stack(children: [
            CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFF0EFFF),
              child: _profileImage != null
                  ? ClipOval(child: Image.file(_profileImage!, width: 110, height: 110, fit: BoxFit.cover))
                  : Text('S', style: TextStyle(fontSize: 45, color: Color(0xFF6C63FF), fontWeight: FontWeight.w700)),
            ),
            Positioned(
              bottom: 0, right: 0,
              child: GestureDetector(
                onTap: _pickImageFromGallery,
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(color: Color(0xFF20C997), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)),
                  child: Icon(Icons.camera_alt, size: 16, color: Colors.white),
                ),
              ),
            ),
          ]),
          SizedBox(height: 12),
          Text(_name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
          Text(_username, style: TextStyle(color: Colors.grey, fontSize: 14)),
          SizedBox(height: 20),

          // Stats Row
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF8B83FF)]), borderRadius: BorderRadius.circular(20)),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              _tapStat('🪙', '$_coins', 'Coins', () => _showWalletDialog(context)),
              _tapStat('⭐', '$_rating', 'Rating', () => _showRatingDialog(context)),
              _tapStat('📚', '$_sessions', 'Sessions', () => _showSessionsDialog(context)),
              _tapStat('🎯', '$_skillsCount', 'Skills', () => _showSkillsDialog(context)),
            ]),
          ),
          SizedBox(height: 20),

          // Badges
          _title('🏆 Badges Earned'), SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            _badge('🎖️', 'Top Teacher', 'Excellent teaching! 🏆'),
            _badge('🏅', '100+ Hours', '100+ hours! ⏰'),
            _badge('📜', 'Skill NFT', 'Blockchain verified! 💎'),
            _badge('💎', _isPremium ? 'Premium' : 'Get Premium', _isPremium ? 'Premium! 🌟' : 'Upgrade! 🔓', isPremium: true),
          ]),
          SizedBox(height: 20),

          // Skills
          _title('📋 My Skills'), SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            _skillChip('📱 Flutter Dev', true),
            _skillChip('☕ Cooking', false),
            _skillChip('📊 Excel', true),
            _skillChip('🎨 Graphic Design', false),
            _skillChip('🐍 Python', false),
          ]),
          SizedBox(height: 24),

          // Menu Items
          _menuItem(context, Icons.school_outlined, 'My Skills', '5 Teaching • 3 Learning', () {
            showDialog(context: context, builder: (ctx) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text('📋 My Skills'), content: Column(mainAxisSize: MainAxisSize.min, children: [
              _skillRow('📱', 'Flutter Dev', 'Teaching', 'Expert'),
              _skillRow('☕', 'Cooking', 'Teaching', 'Intermediate'),
              _skillRow('📊', 'Excel', 'Learning', 'Advanced'),
              _skillRow('🎨', 'Graphic Design', 'Learning', 'Beginner'),
              _skillRow('🐍', 'Python', 'Learning', 'Beginner'),
            ]), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close'))]));
          }),
          _menuItem(context, Icons.history_outlined, 'Session History', '23 sessions completed', () {
            showDialog(context: context, builder: (ctx) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text('📚 Session History'), content: Column(mainAxisSize: MainAxisSize.min, children: [
              _sessionRow('🎬 Video Editing', 'Friday, 4:00 PM', true),
              _sessionRow('🐍 Python Basics', 'Monday, 7:00 PM', true),
              _sessionRow('🎨 Logo Design', 'Wednesday, 5:00 PM', false),
              _sessionRow('📱 Flutter Tips', 'Thursday, 6:00 PM', true),
            ]), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close'))]));
          }),
          _menuItem(context, Icons.wallet_outlined, 'SkillCoins Wallet', '450 coins available', () => _showWalletDialog(context)),
          _menuItem(context, Icons.people_outlined, 'Connections', '12 active connections', () {
            showDialog(context: context, builder: (ctx) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text('👥 Connections'), content: Column(mainAxisSize: MainAxisSize.min, children: [
              ListTile(leading: CircleAvatar(backgroundColor: Color(0xFFE8F5E9), child: Text('A', style: TextStyle(color: Colors.green))), title: Text('Ahmed Khan'), subtitle: Text('Graphic Design')),
              ListTile(leading: CircleAvatar(backgroundColor: Color(0xFFFFF3E0), child: Text('S', style: TextStyle(color: Colors.orange))), title: Text('Sana Ali'), subtitle: Text('Cooking')),
              ListTile(leading: CircleAvatar(backgroundColor: Color(0xFFE3F2FD), child: Text('B', style: TextStyle(color: Colors.blue))), title: Text('Bilal Siddiqui'), subtitle: Text('Flutter Dev')),
            ]), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close'))]));
          }),
          _menuItem(context, Icons.help_outline_outlined, 'Help & Support', 'FAQs, email, chat & report', () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => HelpSupportScreen()));
          }),
          _menuItem(context, Icons.logout, 'Logout', 'Sign out', () => _showLogoutDialog(context)),
          SizedBox(height: 30),
        ]),
      ),
    );
  }

  // ========== WIDGETS ==========
  Widget _tapStat(String e, String v, String l, VoidCallback t) => GestureDetector(onTap: t, child: Column(children: [Text(e, style: TextStyle(fontSize: 22)), SizedBox(height: 4), Text(v, style: TextStyle(color: Color(0xFFFFC107), fontWeight: FontWeight.w700, fontSize: 18)), Text(l, style: TextStyle(color: Colors.white60, fontSize: 10))]));
  Widget _badge(String e, String l, String m, {bool isPremium = false}) => GestureDetector(
    onTap: () {
      if (isPremium && !_isPremium) { setState(() { _isPremium = true; _coins += 100; }); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('🎉 Premium activated! +100 SkillCoins'), backgroundColor: Color(0xFF20C997), behavior: SnackBarBehavior.floating)); }
      else if (!isPremium) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e $m'), backgroundColor: Color(0xFF6C63FF), behavior: SnackBarBehavior.floating));
    },
    child: Column(children: [
      Container(width: 60, height: 60, decoration: BoxDecoration(color: Color(0xFFF8F9FA), borderRadius: BorderRadius.circular(16), border: Border.all(color: _isPremium && isPremium ? Color(0xFF20C997) : Color(0xFFE0E0E0), width: _isPremium && isPremium ? 2 : 1)), child: Center(child: Text(e, style: TextStyle(fontSize: 28)))),
      SizedBox(height: 6), Text(l, style: TextStyle(fontSize: 10, color: Colors.grey.shade700, fontWeight: FontWeight.w600)),
    ]),
  );
  Widget _skillChip(String l, bool v) => GestureDetector(onTap: () => showDialog(context: context, builder: (ctx) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text(l), content: Text('Skill details for $l'), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close'))])), child: Chip(avatar: v ? Icon(Icons.verified, size: 16, color: Color(0xFF20C997)) : null, label: Text(l, style: TextStyle(fontSize: 12)), backgroundColor: Color(0xFFF0EFFF), labelStyle: TextStyle(color: Color(0xFF6C63FF)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))));
  Widget _title(String t) => Padding(padding: EdgeInsets.only(bottom: 4), child: Row(children: [Text(t, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E)))]));
  Widget _menuItem(BuildContext c, IconData i, String t, String s, VoidCallback o) => Card(margin: EdgeInsets.only(bottom: 6), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), child: ListTile(leading: Icon(i, color: Color(0xFF6C63FF)), title: Text(t, style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)), subtitle: Text(s, style: TextStyle(fontSize: 11, color: Colors.grey)), trailing: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey), onTap: o));
  Widget _skillRow(String e, String n, String t, String l) => Padding(padding: EdgeInsets.symmetric(vertical: 6), child: Row(children: [Text(e, style: TextStyle(fontSize: 20)), SizedBox(width: 10), Expanded(child: Text(n, style: TextStyle(fontWeight: FontWeight.w500))), Container(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: t == 'Teaching' ? Color(0xFFE8F5E9) : Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(10)), child: Text(t, style: TextStyle(fontSize: 10, color: t == 'Teaching' ? Colors.green : Colors.orange))), SizedBox(width: 8), Text(l, style: TextStyle(fontSize: 11))]));
  Widget _sessionRow(String t, String d, bool c) => Padding(padding: EdgeInsets.symmetric(vertical: 6), child: Row(children: [Icon(c ? Icons.check_circle : Icons.schedule, color: c ? Color(0xFF20C997) : Color(0xFFFFC107), size: 20), SizedBox(width: 10), Expanded(child: Text(t, style: TextStyle(fontWeight: FontWeight.w500))), Text(d, style: TextStyle(fontSize: 11, color: Colors.grey))]));

  // ========== DIALOGS ==========
  void _showEditProfileDialog(BuildContext c) {
    final n = TextEditingController(text: _name), u = TextEditingController(text: _username);
    showDialog(context: c, builder: (ctx) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text('✏️ Edit Profile'), content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: n, decoration: InputDecoration(labelText: 'Name', prefixIcon: Icon(Icons.person))), SizedBox(height: 12), TextField(controller: u, decoration: InputDecoration(labelText: 'Username', prefixIcon: Icon(Icons.alternate_email)))]), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel')), ElevatedButton(onPressed: () { setState(() { _name = n.text.isNotEmpty ? n.text : _name; _username = u.text.isNotEmpty ? u.text : _username; }); Navigator.pop(ctx); ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text('✅ Updated!'), backgroundColor: Color(0xFF20C997), behavior: SnackBarBehavior.floating)); }, style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF6C63FF)), child: Text('Save', style: TextStyle(color: Colors.white)))]));
  }
  void _showRatingDialog(BuildContext c) => showDialog(context: c, builder: (ctx) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text('⭐ Rating'), content: Text('⭐ $_rating / 5.0\n\n⭐⭐⭐⭐⭐ 15\n⭐⭐⭐⭐ 5\n⭐⭐⭐ 2'), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close'))]));
  void _showSessionsDialog(BuildContext c) => showDialog(context: c, builder: (ctx) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text('📚 $_sessions Sessions'), content: Text('✅ 20 Completed\n🔄 2 In Progress\n⏳ 1 Scheduled'), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close'))]));
  void _showSkillsDialog(BuildContext c) => showDialog(context: c, builder: (ctx) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text('🎯 $_skillsCount Skills'), content: Text('🧑‍🏫 3 Teaching\n📖 2 Learning'), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close'))]));
  void _showWalletDialog(BuildContext c) => showDialog(context: c, builder: (ctx) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Row(children: [Text('🪙'), SizedBox(width: 8), Text('Wallet')]), content: Column(mainAxisSize: MainAxisSize.min, children: [Text('💰 Balance: $_coins', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)), SizedBox(height: 16), Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Color(0xFFF0EFFF), borderRadius: BorderRadius.circular(12)), child: Column(children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('📈 Earned'), Text('+120', style: TextStyle(color: Colors.green, fontWeight: FontWeight.w700))]), SizedBox(height: 8), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('💸 Spent'), Text('-30', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700))]), SizedBox(height: 8), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('🎯 Next at'), Text('500', style: TextStyle(color: Color(0xFF6C63FF), fontWeight: FontWeight.w700))])])), SizedBox(height: 12), Text('🔥 5 day streak!', style: TextStyle(color: Color(0xFF20C997), fontWeight: FontWeight.w600))]), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close'))]));
  void _showLogoutDialog(BuildContext c) => showDialog(context: c, builder: (ctx) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text('Logout'), content: Text('Are you sure?'), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel')), ElevatedButton(onPressed: () { Navigator.pop(ctx); Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen())); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: Text('Logout', style: TextStyle(color: Colors.white)))]));
}