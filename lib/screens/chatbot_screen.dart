import 'package:flutter/material.dart';
import '../design_system.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final List<Map<String, String>> _msgs = [
    {
      'role': 'bot',
      'text':
          "Hi! I'm TalentBot 🤖 — your AI guide inside TalentExcel. Ask me about your assignments, mentor, progress, or anything else!",
    },
  ];

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _loading = false;

  final Map<String, String> _replies = {
    "my assignments":
        "You have 2 pending:\n1️⃣ React Fundamentals Quiz — due today\n2️⃣ Business Model Canvas — due tomorrow\n\nTap the Tasks tab to view & submit!",
    "my progress":
        "Your snapshot:\n\n🔥 14-day streak\n⭐ 850 points earned\n🏆 Ranked #7 globally\n📈 68% daily progress\n\nYou're in the top 15%!",
    "my mentor":
        "Your mentor is Dr. Sarah Johnson 👩‍🏫\nSenior PM at Google · ⭐ 5.0 rating\n\nNext session: Today at 3:00 PM. She reviewed your last assignment — check the Tasks tab!",
    "upcoming meetings":
        "Upcoming meetings:\n\n📅 Mentor 1-on-1 — Today, 3:00 PM\n📅 Group Workshop — Mar 4, 10:00 AM\n📅 Pitch Practice — Mar 6, 2:00 PM\n\nReminders are set!",
  };

  void _send(String text) async {
    if (text.trim().isEmpty) return;
    setState(() {
      _msgs.add({'role': 'user', 'text': text});
      _loading = true;
    });
    _controller.clear();
    _scrollToBottom();

    await Future.delayed(const Duration(milliseconds: 900));

    String query = text.toLowerCase().trim();
    // Strip emojis for matching
    query = query
        .replaceAll(RegExp(r'[\u{10000}-\u{10FFFF}]', unicode: true), '')
        .trim();

    final reply =
        _replies[query] ??
        _replies[query.replaceAll('my ', '')] ??
        "Great question! I'll connect you with your mentor for details. In the meantime, your Dashboard has the latest updates. 💡";

    if (mounted) {
      setState(() {
        _msgs.add({'role': 'bot', 'text': reply});
        _loading = false;
      });
      _scrollToBottom();
    }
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(14),
              itemCount: _msgs.length + (_loading ? 1 : 0),
              itemBuilder: (context, idx) {
                if (idx == _msgs.length && _loading) return _buildLoading();
                return _buildMsgItem(_msgs[idx]);
              },
            ),
          ),
          _buildQuickReplies(),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 44, 20, 14),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1.5)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.purple, Color(0xFFA87BFF)],
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: AppColors.purple.withOpacity(0.4),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Center(
              child: Text('🤖', style: TextStyle(fontSize: 22)),
            ),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'TalentBot',
                style: TextStyle(
                  fontFamily: 'DM Serif Display',
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Row(
                children: [
                  StatusDot(color: AppColors.accent),
                  SizedBox(width: 5),
                  Text(
                    'Online · AI Assistant',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMsgItem(Map<String, String> m) {
    final bool isUser = m['role'] == 'user';
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            Container(
              width: 26,
              height: 26,
              margin: const EdgeInsets.only(right: 7),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.purple, Color(0xFFA87BFF)],
                ),
                borderRadius: BorderRadius.circular(7),
              ),
              child: const Center(
                child: Text('🤖', style: TextStyle(fontSize: 13)),
              ),
            ),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: isUser ? AppColors.primaryGradient : null,
                color: isUser ? null : AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: isUser
                      ? const Radius.circular(18)
                      : const Radius.circular(4),
                  bottomRight: isUser
                      ? const Radius.circular(4)
                      : const Radius.circular(18),
                ),
                boxShadow: [
                  BoxShadow(
                    color: isUser
                        ? AppColors.primary.withOpacity(0.25)
                        : AppColors.text.withOpacity(0.07),
                    blurRadius: isUser ? 28 : 8,
                    offset: Offset(0, isUser ? 8 : 2),
                  ),
                ],
                border: isUser
                    ? null
                    : Border.all(color: AppColors.border, width: 1.5),
              ),
              child: Text(
                m['text']!,
                style: TextStyle(
                  color: isUser ? Colors.white : AppColors.text,
                  fontSize: 14,
                  fontWeight: isUser ? FontWeight.w600 : FontWeight.normal,
                  height: 1.65,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoading() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            margin: const EdgeInsets.only(right: 7),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.purple, Color(0xFFA87BFF)],
              ),
              borderRadius: BorderRadius.circular(7),
            ),
            child: const Center(
              child: Text('🤖', style: TextStyle(fontSize: 13)),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomRight: Radius.circular(18),
                bottomLeft: Radius.circular(4),
              ),
              border: Border.all(color: AppColors.border, width: 1.5),
            ),
            child: const Row(
              children: [
                LoadingDot(delay: 0),
                SizedBox(width: 5),
                LoadingDot(delay: 1),
                SizedBox(width: 5),
                LoadingDot(delay: 2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickReplies() {
    final replies = [
      "My Assignments",
      "My Progress",
      "My Mentor",
      "Upcoming Meetings",
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
      child: Row(
        children: replies.map((q) {
          return GestureDetector(
            onTap: () => _send(q),
            child: Container(
              margin: const EdgeInsets.only(right: 7),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border, width: 1.5),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0D0D1B3E),
                    blurRadius: 3,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: Text(
                q,
                style: const TextStyle(
                  color: AppColors.mid,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildInputBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 22),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(color: AppColors.border, width: 1.5),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0D0D1B3E),
                    blurRadius: 3,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: TextField(
                controller: _controller,
                onSubmitted: _send,
                decoration: const InputDecoration(
                  hintText: "Ask TalentBot anything...",
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 13),
                ),
              ),
            ),
          ),
          const SizedBox(width: 9),
          GestureDetector(
            onTap: () => _send(_controller.text),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(13),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.28),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(Icons.arrow_upward, color: Colors.white, size: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StatusDot extends StatelessWidget {
  final Color color;
  const StatusDot({super.key, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class LoadingDot extends StatefulWidget {
  final int delay;
  const LoadingDot({super.key, required this.delay});
  @override
  State<LoadingDot> createState() => _LoadingDotState();
}

class _LoadingDotState extends State<LoadingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _anim;
  @override
  void initState() {
    super.initState();
    _anim =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 600),
        )..addStatusListener((status) {
          if (status == AnimationStatus.completed) _anim.reverse();
          if (status == AnimationStatus.dismissed) _anim.forward();
        });
    Future.delayed(Duration(milliseconds: widget.delay * 200), () {
      if (mounted) _anim.forward();
    });
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, child) => Opacity(
        opacity: 0.3 + (_anim.value * 0.7),
        child: Transform.translate(
          offset: Offset(0, -6 * _anim.value),
          child: Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
