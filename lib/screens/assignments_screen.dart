import 'package:flutter/material.dart';
import '../design_system.dart';
import '../widgets/pill.dart';
import '../widgets/custom_button.dart';

class AssignmentsScreen extends StatefulWidget {
  final bool isMentor;

  const AssignmentsScreen({super.key, required this.isMentor});

  @override
  State<AssignmentsScreen> createState() => _AssignmentsScreenState();
}

class _AssignmentsScreenState extends State<AssignmentsScreen> {
  String _filter = 'all';
  int? _selectedId;
  final TextEditingController _reviewController = TextEditingController();

  final List<Map<String, dynamic>> _items = [
    {
      'id': 1,
      'title': "React Fundamentals Quiz",
      'desc':
          "Complete 20 questions on React hooks, state, and props. Build a mini counter app to demonstrate your understanding.",
      'due': "Mar 3",
      'status': "pending",
      'type': "assignment",
      'pts': 100,
      'review': null,
    },
    {
      'id': 2,
      'title': "Business Model Canvas",
      'desc':
          "Create a comprehensive BMC for your startup idea with all 9 building blocks filled out thoroughly.",
      'due': "Mar 4",
      'status': "in-progress",
      'type': "project",
      'pts': 200,
      'review': null,
    },
    {
      'id': 3,
      'title': "Weekly Reflection Report",
      'desc':
          "Write a 500-word reflection on your learning journey this week including 3 wins, 2 challenges.",
      'due': "Mar 1",
      'status': "done",
      'type': "assignment",
      'pts': 50,
      'review':
          "Great reflection! Your insight into your learning process is impressive. Be more specific with action items next time. — Dr. Sarah · 9/10",
    },
    {
      'id': 4,
      'title': "Pitch Deck Design",
      'desc':
          "Design a 10-slide pitch deck for your project using the community template provided.",
      'due': "Mar 7",
      'status': "pending",
      'type': "project",
      'pts': 300,
      'review': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    if (_selectedId != null) {
      final item = _items.firstWhere((it) => it['id'] == _selectedId);
      return _buildDetailView(item);
    }

    final filtered = _filter == 'all'
        ? _items
        : _items.where((it) => it['status'] == _filter).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          _buildHeader(),
          _buildQuickStats(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              itemCount: filtered.length,
              itemBuilder: (context, idx) =>
                  _buildAssignmentItem(filtered[idx]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.isMentor ? "Student Submissions" : "Assignments",
            style: Theme.of(context).textTheme.displayMedium,
          ),
          const SizedBox(height: 13),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['all', 'pending', 'in-progress', 'done'].map((f) {
                final bool isActive = _filter == f;
                return GestureDetector(
                  onTap: () => setState(() => _filter = f),
                  child: Container(
                    margin: const EdgeInsets.only(right: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.primary : AppColors.bg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      f == 'all' ? 'All' : f.replaceAll('-', ' '),
                      style: TextStyle(
                        color: isActive ? Colors.white : AppColors.mid,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    final stats = [
      {
        'l': 'Pending',
        'v': _items.where((it) => it['status'] == 'pending').length,
        'c': AppColors.danger,
        'bg': AppColors.dangerSoft,
      },
      {
        'l': 'In Progress',
        'v': _items.where((it) => it['status'] == 'in-progress').length,
        'c': AppColors.gold,
        'bg': AppColors.goldSoft,
      },
      {
        'l': 'Done',
        'v': _items.where((it) => it['status'] == 'done').length,
        'c': AppColors.accent,
        'bg': AppColors.accentSoft,
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 13, 16, 0),
      child: Row(
        children: stats.map((s) {
          return Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4.5),
              padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 8),
              decoration: BoxDecoration(
                color: s['bg'] as Color,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Column(
                children: [
                  Text(
                    s['v'].toString(),
                    style: TextStyle(
                      fontFamily: 'DM Serif Display',
                      fontSize: 21,
                      color: s['c'] as Color,
                    ),
                  ),
                  Text(
                    s['l'] as String,
                    style: TextStyle(
                      color: s['c'] as Color,
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAssignmentItem(Map<String, dynamic> it) {
    Color col = AppColors.danger;
    if (it['status'] == 'done') col = AppColors.accent;
    if (it['status'] == 'in-progress') col = AppColors.gold;

    return GestureDetector(
      onTap: () => setState(() => _selectedId = it['id']),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          margin: const EdgeInsets.only(bottom: 9),
          decoration: AppDesign.cardDecoration.copyWith(
            border: Border.all(color: AppColors.border, width: 1.5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: IntrinsicHeight(
            child: Row(
              children: [
                Container(width: 4, color: col),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Pill(
                                    color: it['type'] == 'project'
                                        ? AppColors.orange
                                        : AppColors.purple,
                                    backgroundColor: it['type'] == 'project'
                                        ? AppColors.orangeSoft
                                        : AppColors.purpleSoft,
                                    child: Text(
                                      it['type'] == 'project'
                                          ? '🚀 PROJECT'
                                          : '📋 TASK',
                                    ),
                                  ),
                                  if (it['review'] != null) ...[
                                    const SizedBox(width: 6),
                                    const Pill(
                                      color: AppColors.accent,
                                      backgroundColor: AppColors.accentSoft,
                                      child: Text('✅ Reviewed'),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 7),
                              Text(
                                it['title'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  Text(
                                    'Due: ${it['due']}',
                                    style: const TextStyle(
                                      color: AppColors.soft,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(width: 9),
                                  Text(
                                    '🏆 ${it['pts']} pts',
                                    style: const TextStyle(
                                      color: AppColors.gold,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        StatusBadge(status: it['status']),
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

  Widget _buildDetailView(Map<String, dynamic> item) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          _buildDetailHeader(item),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: AppDesign.cardDecoration,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'DESCRIPTION',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.soft,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item['desc'],
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.mid,
                            height: 1.7,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 13),
                  if (item['review'] != null) _buildReviewCard(item['review']),
                  const SizedBox(height: 13),
                  if (widget.isMentor &&
                      item['status'] == 'done' &&
                      item['review'] == null)
                    _buildMentorInput(item['id']),
                  if (!widget.isMentor && item['status'] != 'done')
                    Column(
                      children: [
                        CustomButton(
                          text: '📎 Upload Submission',
                          isPrimary: false,
                          onPressed: () {},
                        ),
                        const SizedBox(height: 9),
                        CustomButton(
                          text: '✅ Mark as Completed',
                          onPressed: () => _markDone(item['id']),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailHeader(Map<String, dynamic> item) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(20, 44, 20, 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => setState(() => _selectedId = null),
            child: const Row(
              children: [
                Icon(Icons.arrow_back, color: AppColors.primary, size: 16),
                SizedBox(width: 5),
                Text(
                  'Back',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Pill(
                color: item['type'] == 'project'
                    ? AppColors.orange
                    : AppColors.purple,
                child: Text(
                  item['type'] == 'project' ? '🚀 PROJECT' : '📋 TASK',
                ),
              ),
              const SizedBox(width: 7),
              StatusBadge(status: item['status']),
            ],
          ),
          const SizedBox(height: 8),
          Text(item['title'], style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                'Due: ${item['due']}',
                style: const TextStyle(color: AppColors.soft, fontSize: 13),
              ),
              const SizedBox(width: 12),
              Text(
                '🏆 ${item['pts']} pts',
                style: const TextStyle(
                  color: AppColors.gold,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(String review) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.accentSoft,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.accent.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text('👩‍🏫', style: TextStyle(fontSize: 13)),
              SizedBox(width: 8),
              Text(
                'MENTOR REVIEW',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Text(
            review,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.mid,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMentorInput(int id) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: AppDesign.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'WRITE REVIEW',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: AppColors.soft,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 9),
          TextField(
            controller: _reviewController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: "Write detailed feedback...",
              hintStyle: const TextStyle(color: AppColors.soft),
              fillColor: AppColors.bg,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.border),
              ),
            ),
          ),
          const SizedBox(height: 10),
          CustomButton(
            text: 'Submit Review',
            onPressed: () => _submitReview(id),
          ),
        ],
      ),
    );
  }

  void _markDone(int id) {
    setState(() {
      final idx = _items.indexWhere((it) => it['id'] == id);
      _items[idx]['status'] = 'done';
      _selectedId = null;
    });
  }

  void _submitReview(int id) {
    if (_reviewController.text.isEmpty) return;
    setState(() {
      final idx = _items.indexWhere((it) => it['id'] == id);
      _items[idx]['review'] = "${_reviewController.text} — Dr. Sarah";
      _selectedId = null;
      _reviewController.clear();
    });
  }
}
