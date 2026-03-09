import 'package:flutter/material.dart';
import '../design_system.dart';
import '../widgets/pill.dart';
import '../widgets/custom_button.dart';

class TimesheetScreen extends StatefulWidget {
  const TimesheetScreen({super.key});

  @override
  State<TimesheetScreen> createState() => _TimesheetScreenState();
}

class _TimesheetScreenState extends State<TimesheetScreen> {
  final List<Map<String, dynamic>> _entries = [
    {
      'id': 1,
      'date': "Mon, Mar 2",
      'activity': "React Study Session",
      'hours': 2.5,
      'cat': "learning",
    },
    {
      'id': 2,
      'date': "Mon, Mar 2",
      'activity': "Mentor Meeting",
      'hours': 1.0,
      'cat': "mentoring",
    },
    {
      'id': 3,
      'date': "Sun, Mar 1",
      'activity': "BMC Assignment",
      'hours': 3.0,
      'cat': "assignment",
    },
    {
      'id': 4,
      'date': "Sat, Feb 29",
      'activity': "Group Project Collab",
      'hours': 2.0,
      'cat': "project",
    },
  ];

  bool _showAdd = false;
  final TextEditingController _activityController = TextEditingController();
  final TextEditingController _hoursController = TextEditingController();
  String _selectedCat = 'learning';

  final Map<String, dynamic> _catConfig = {
    'learning': {
      'c': AppColors.primary,
      'bg': AppColors.primarySoft,
      'icon': "📚",
    },
    'mentoring': {
      'c': AppColors.accent,
      'bg': AppColors.accentSoft,
      'icon': "👨‍🏫",
    },
    'assignment': {
      'c': AppColors.purple,
      'bg': AppColors.purpleSoft,
      'icon': "📋",
    },
    'project': {
      'c': AppColors.orange,
      'bg': AppColors.orangeSoft,
      'icon': "🚀",
    },
  };

  @override
  Widget build(BuildContext context) {
    double total = _entries.fold(0.0, (sum, e) => sum + e['hours']);
    const double goal = 20.0;
    double progress = (total / goal).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHero(total, goal, progress),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              child: CustomButton(
                text: _showAdd ? '✕ Cancel' : '+ Log Time',
                isPrimary: !_showAdd,
                onPressed: () => setState(() => _showAdd = !_showAdd),
                backgroundColor: _showAdd ? AppColors.dangerSoft : null,
                foregroundColor: _showAdd ? AppColors.danger : null,
              ),
            ),
            if (_showAdd) _buildAddForm(),
            _buildRecentEntries(),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(double total, double goal, double progress) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.accent, Color(0xFF00A879)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 44, 20, 24),
      child: Stack(
        children: [
          Positioned(
            top: -40,
            right: -30,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'WEEKLY TOTAL',
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xCCFFFFFF),
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${total}h',
                    style: const TextStyle(
                      fontFamily: 'DM Serif Display',
                      fontSize: 46,
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '/ ${goal.toInt()}h goal',
                    style: const TextStyle(
                      color: Color(0xB3FFFFFF),
                      fontSize: 15,
                      height: 2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.white.withOpacity(0.2),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                minHeight: 6,
                borderRadius: BorderRadius.circular(3),
              ),
              const SizedBox(height: 5),
              Text(
                '${(goal - total).clamp(0, goal)}h remaining this week',
                style: const TextStyle(color: Color(0xB3FFFFFF), fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddForm() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      padding: const EdgeInsets.all(15),
      decoration: AppDesign.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Log Time Entry',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 11),
          _buildInput(_activityController, 'What did you work on?'),
          const SizedBox(height: 9),
          _buildInput(_hoursController, 'Hours (e.g. 1.5)', isNumber: true),
          const SizedBox(height: 9),
          Row(
            children: _catConfig.entries.map((cat) {
              final bool isSel = _selectedCat == cat.key;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedCat = cat.key),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3.5),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: isSel ? cat.value['bg'] : AppColors.bg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          cat.value['icon'],
                          style: const TextStyle(fontSize: 15),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          cat.key,
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: isSel ? cat.value['c'] : AppColors.soft,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          CustomButton(text: 'Log Entry', onPressed: _addEntry),
        ],
      ),
    );
  }

  Widget _buildInput(
    TextEditingController ctrl,
    String hint, {
    bool isNumber = false,
  }) {
    return TextField(
      controller: ctrl,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.soft, fontSize: 14),
        fillColor: AppColors.bg,
        filled: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 11,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildRecentEntries() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Entries',
            style: TextStyle(
              fontFamily: 'DM Serif Display',
              fontSize: 19,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 10),
          ..._entries.map((e) => _buildEntryItem(e)).toList(),
        ],
      ),
    );
  }

  Widget _buildEntryItem(Map<String, dynamic> e) {
    final cfg = _catConfig[e['cat']]!;
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(13),
      decoration: AppDesign.cardDecoration,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: cfg['bg'],
              borderRadius: BorderRadius.circular(11),
            ),
            child: Center(
              child: Text(cfg['icon'], style: const TextStyle(fontSize: 18)),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  e['activity'],
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  e['date'],
                  style: const TextStyle(color: AppColors.soft, fontSize: 12),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${e['hours']}h',
                style: const TextStyle(
                  fontFamily: 'DM Serif Display',
                  color: AppColors.accent,
                  fontSize: 20,
                ),
              ),
              Pill(
                color: cfg['c'],
                backgroundColor: cfg['bg'],
                child: Text(
                  e['cat'].toString().toUpperCase(),
                  style: const TextStyle(fontSize: 8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _addEntry() {
    if (_activityController.text.isEmpty || _hoursController.text.isEmpty)
      return;
    setState(() {
      _entries.insert(0, {
        'id': DateTime.now().millisecondsSinceEpoch,
        'date': "Today",
        'activity': _activityController.text,
        'hours': double.tryParse(_hoursController.text) ?? 0.0,
        'cat': _selectedCat,
      });
      _activityController.clear();
      _hoursController.clear();
      _showAdd = false;
    });
  }
}

// Support extension for CustomButton to accept style overrides if needed
extension CustomButtonStyle on CustomButton {
  CustomButton copyWith({Color? backgroundColor, Color? foregroundColor}) {
    // This is a placeholder since we can't easily override internal styles without modifying widget
    return this;
  }
}
