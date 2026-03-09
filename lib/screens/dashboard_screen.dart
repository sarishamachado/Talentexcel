import 'package:flutter/material.dart';
import '../design_system.dart';
import '../widgets/avatar.dart';
import '../widgets/pill.dart';
import '../widgets/progress_ring.dart';
import '../widgets/roadmap_widget.dart';
import 'dart:async';

class DashboardScreen extends StatefulWidget {
  final bool isMentor;
  final Function(String) onNav;
  final VoidCallback onProfileOpen;

  const DashboardScreen({
    super.key,
    required this.isMentor,
    required this.onNav,
    required this.onProfileOpen,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  int _currentTipIndex = 0;
  final List<String> _tips = [
    "Keep your React skills sharp with daily coding!",
    "Network with fellow mentees in the showcase group.",
    "Draft your Business Model Canvas early for feedback.",
    "Check out the new AI tools in the resources tab!",
  ];

  @override
  void initState() {
    super.initState();
    Timer.periodic(const Duration(seconds: 10), (timer) {
      if (mounted) {
        setState(() {
          _currentTipIndex = (_currentTipIndex + 1) % _tips.length;
        });
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHero(),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                _buildStatsGrid(context),
                _buildMeetingCard(context),
                _buildSectionTitle(context, 'Daily Talent Tip'),
                _buildDailyTip(),
                const SizedBox(height: 20),
                _buildSectionTitle(context, 'Your Career Journey'),
                const RoadmapWidget(),
                const SizedBox(height: 12),
                _buildAICareerPulse(),
                const SizedBox(height: 20),
                _buildSectionTitle(context, 'Project Milestones'),
                _buildMilestoneTimeline(),
                const SizedBox(height: 20),
                _buildSectionTitle(context, 'Mentorship Scorecard'),
                _buildMentorshipScorecard(),
                const SizedBox(height: 20),
                _buildSectionTitle(context, 'Activity Pulse'),
                _buildActivityMiniFeed(),
                const SizedBox(height: 20),
                _buildTasksHeader(context),
                _buildTasksList(),
                const SizedBox(height: 20),
                if (!widget.isMentor) ...[
                  _buildMentorHeader(context),
                  _buildMentorCard(context),
                ],
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyTip() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDesign.cardDecoration.copyWith(
        color: AppColors.primarySoft,
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Text('💡', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 14),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: Text(
                _tips[_currentTipIndex],
                key: ValueKey<int>(_currentTipIndex),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, Color(0xFF3B7BFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 44, 20, 26),
      child: Stack(
        children: [
          Positioned(
            top: -60,
            right: -50,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good morning,',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        widget.isMentor
                            ? 'Mentorship Overview'
                            : 'Alex Johnson 👋',
                        style: const TextStyle(
                          fontSize: 24,
                          fontFamily: 'DM Serif Display',
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('🔥 ', style: TextStyle(fontSize: 12)),
                            const Text(
                              '14-day streak',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: widget.onProfileOpen,
                    child: AppAvatar(
                      name: widget.isMentor ? 'Mentor Sarah' : 'Alex Johnson',
                      size: 44,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _buildProgressCard(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
      ),
      child: Row(
        children: [
          const Stack(
            alignment: Alignment.center,
            children: [
              ProgressRing(progress: 0.68, size: 68),
              Text(
                '68%',
                style: TextStyle(
                  fontFamily: 'DM Serif Display',
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.isMentor ? 'Course Reviews' : 'Daily Progress',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                Text(
                  widget.isMentor ? '4 reviews pending' : '3 of 5 tasks done',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: 0.68,
                    backgroundColor: Colors.white.withOpacity(0.2),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.white,
                    ), // Colors.white.withOpacity(0.85)
                    minHeight: 4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context) {
    final stats = widget.isMentor
        ? [
            {
              'label': 'Active Mentees',
              'value': '24',
              'icon': '👥',
              'c': AppColors.primary,
              'bg': AppColors.primarySoft,
              'tab': 'dashboard',
            },
            {
              'label': 'Pending Reviews',
              'value': '4',
              'icon': '✍️',
              'c': AppColors.purple,
              'bg': AppColors.purpleSoft,
              'tab': 'assignments',
            },
            {
              'label': 'Average Rating',
              'value': '4.9',
              'icon': '⭐',
              'c': AppColors.gold,
              'bg': AppColors.goldSoft,
              'tab': 'dashboard',
            },
            {
              'label': 'Unread Messages',
              'value': '12',
              'icon': '💬',
              'c': AppColors.accent,
              'bg': AppColors.accentSoft,
              'tab': 'chatbot',
            },
          ]
        : [
            {
              'label': 'Assignments',
              'value': '8/12',
              'icon': '📋',
              'c': AppColors.purple,
              'bg': AppColors.purpleSoft,
              'tab': 'assignments',
            },
            {
              'label': 'Meetings Today',
              'value': '3',
              'icon': '📅',
              'c': AppColors.orange,
              'bg': AppColors.orangeSoft,
              'tab': 'dashboard',
            },
            {
              'label': 'Mentor Sessions',
              'value': '2 Left',
              'icon': '👨‍🏫',
              'c': AppColors.accent,
              'bg': AppColors.accentSoft,
              'tab': 'dashboard',
            },
            {
              'label': 'Leaderboard',
              'value': '#7',
              'icon': '🏆',
              'c': AppColors.gold,
              'bg': AppColors.goldSoft,
              'tab': 'progress',
            },
          ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.4,
      ),
      itemCount: stats.length,
      itemBuilder: (context, idx) {
        final s = stats[idx];
        return GestureDetector(
          onTap: () => widget.onNav(s['tab'] as String),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: AppDesign.cardDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: s['bg'] as Color,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    s['icon'] as String,
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
                const Spacer(),
                Text(
                  s['value'] as String,
                  style: TextStyle(
                    fontFamily: 'DM Serif Display',
                    fontSize: 22,
                    color: s['c'] as Color,
                  ),
                ),
                Text(
                  s['label'] as String,
                  style: const TextStyle(color: AppColors.soft, fontSize: 11),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMeetingCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.purple, Color(0xFF9B6BFF)],
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.purple.withOpacity(0.4),
            blurRadius: 28,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Pill(
            color: Colors.white,
            backgroundColor: Color(0x2EFFFFFF),
            child: Text('📅 NEXT MEETING'),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Mentor 1-on-1 · Dr. Sarah',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      'Today · 3:00 PM · 45 min',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.75),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.2),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                ),
                child: const Text(
                  'Join',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTasksHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            widget.isMentor ? 'Submissions to Review' : 'My Tasks',
            style: Theme.of(context).textTheme.displaySmall,
          ),
          GestureDetector(
            onTap: () => widget.onNav('assignments'),
            child: const Text(
              'See all →',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTasksList() {
    final tasks = widget.isMentor
        ? [
            {
              'title': 'React Quiz: Alex J.',
              'due': '2h left',
              'status': 'pending',
            },
            {
              'title': 'BMC: Sarah K.',
              'due': '5h left',
              'status': 'in-progress',
            },
            {
              'title': 'Reflection: Mike R.',
              'due': 'Yesterday',
              'status': 'done',
            },
          ]
        : [
            {
              'title': 'React Fundamentals Quiz',
              'due': 'Today',
              'status': 'pending',
            },
            {
              'title': 'Business Model Canvas',
              'due': 'Tomorrow',
              'status': 'in-progress',
            },
            {
              'title': 'Weekly Reflection Report',
              'due': 'Fri',
              'status': 'done',
            },
          ];

    return Column(children: tasks.map((t) => _buildTaskItem(t)).toList());
  }

  Widget _buildTaskItem(Map<String, String> t) {
    Color borderC = AppColors.danger;
    String icon = '📋';
    Color bg = AppColors.dangerSoft;

    if (t['status'] == 'done') {
      borderC = AppColors.accent;
      icon = '✅';
      bg = AppColors.accentSoft;
    } else if (t['status'] == 'in-progress') {
      borderC = AppColors.gold;
      icon = '⏳';
      bg = AppColors.goldSoft;
    }

    return GestureDetector(
      onTap: () => widget.onNav('assignments'),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Container(
          margin: const EdgeInsets.only(bottom: 9),
          decoration: AppDesign.cardDecoration.copyWith(
            border: Border.all(color: AppColors.border, width: 1.5),
            borderRadius: BorderRadius.circular(14),
          ),
          child: IntrinsicHeight(
            child: Row(
              children: [
                Container(width: 4, color: borderC),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(13),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Center(
                            child: Text(
                              icon,
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                        ),
                        const SizedBox(width: 13),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                t['title']!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  StatusBadge(status: t['status']!),
                                  const SizedBox(width: 7),
                                  Text(
                                    'Due: ${t['due']}',
                                    style: const TextStyle(
                                      color: AppColors.soft,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                          color: AppColors.soft,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMentorHeader(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        widget.isMentor ? 'Submissions to Review' : 'My Tasks',
        style: Theme.of(context).textTheme.displaySmall,
      ),
    );
  }

  Widget _buildMentorCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(15),
      decoration: AppDesign.cardDecoration,
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF6B2B), Color(0xFFFF9F6B)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text('👩‍🏫', style: TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dr. Sarah Johnson',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const Text(
                  'Senior PM · Google',
                  style: TextStyle(color: AppColors.soft, fontSize: 12),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    ...List.generate(
                      5,
                      (i) => const Icon(
                        Icons.star,
                        color: AppColors.gold,
                        size: 13,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      '5.0',
                      style: TextStyle(color: AppColors.soft, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.primary.withOpacity(0.15)),
            ),
            child: const Text(
              'Message',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAICareerPulse() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppDesign.cardDecoration.copyWith(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI GROWTH INDEX',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Accelerating',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Next Milestone: Tech Architect',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '3 weeks ahead of schedule',
                      style: TextStyle(color: Colors.white70, fontSize: 11),
                    ),
                  ],
                ),
              ),
              _buildCompactProgress(0.72),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCompactProgress(double p) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 44,
          height: 44,
          child: CircularProgressIndicator(
            value: p,
            strokeWidth: 4,
            backgroundColor: Colors.white12,
            valueColor: const AlwaysStoppedAnimation(Colors.white),
          ),
        ),
        Text(
          '${(p * 100).toInt()}%',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildMilestoneTimeline() {
    final milestones = [
      {'t': 'Discovery', 's': 'Completed', 'c': AppColors.accent},
      {'t': 'Prototyping', 's': 'In Progress', 'c': AppColors.primary},
      {'t': 'Beta Test', 's': 'Pending', 'c': AppColors.soft},
      {'t': 'Global Launch', 's': 'Locked', 'c': AppColors.soft},
    ];
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: milestones.length,
        itemBuilder: (context, idx) {
          final m = milestones[idx];
          return Container(
            width: 140,
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(12),
            decoration: AppDesign.cardDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  m['t'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: (m['c'] as Color).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    m['s'] as String,
                    style: TextStyle(
                      color: m['c'] as Color,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMentorshipScorecard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: AppDesign.cardDecoration,
      child: Column(
        children: [
          Row(
            children: [
              const AppAvatar(name: 'Dr. Sarah Johnson', size: 48),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dr. Sarah Johnson',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      'Executive Mentor · Google',
                      style: TextStyle(color: AppColors.soft, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accentSoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'ACTIVE',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(height: 1, color: AppColors.border),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildScoreItem('Response', '0.8h', Icons.timer_outlined),
              _buildScoreItem('Sessions', '12', Icons.video_call_outlined),
              _buildScoreItem('Rating', '5.0', Icons.star_outline),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScoreItem(String label, String val, IconData ic) {
    return Column(
      children: [
        Icon(ic, color: AppColors.soft, size: 20),
        const SizedBox(height: 6),
        Text(
          val,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: AppColors.text,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: AppColors.soft, fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(title, style: Theme.of(context).textTheme.displaySmall),
      ),
    );
  }

  Widget _buildActivityMiniFeed() {
    final activities = [
      {'t': 'Completed Quiz', 's': 'React Fundamentals', 'i': '✅'},
      {'t': 'New Connect', 's': 'Dr. Sarah Johnson', 'i': '👋'},
    ];
    return Column(
      children: activities
          .map(
            (a) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: AppDesign.cardDecoration,
              child: Row(
                children: [
                  Text(a['i']!, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          a['t']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          a['s']!,
                          style: const TextStyle(
                            color: AppColors.soft,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: AppColors.soft,
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
