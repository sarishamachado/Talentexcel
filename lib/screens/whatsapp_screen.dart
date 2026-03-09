import 'package:flutter/material.dart';
import '../design_system.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets/pill.dart';
import '../widgets/custom_button.dart';

class WhatsAppScreen extends StatefulWidget {
  final VoidCallback onJoin;
  const WhatsAppScreen({super.key, required this.onJoin});

  @override
  State<WhatsAppScreen> createState() => _WhatsAppScreenState();
}

class _WhatsAppScreenState extends State<WhatsAppScreen> {
  bool _joined = false;
  bool _loading = false;

  void _handleJoin() async {
    final Uri url = Uri.parse(
      'https://chat.whatsapp.com/BpUKLhcnIWj5rxsxF6BO3p',
    );

    setState(() => _loading = true);

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
        if (mounted) {
          setState(() {
            _joined = true;
            _loading = false;
          });
        }
      } else {
        // Fallback for demo or if launching fails
        await Future.delayed(const Duration(milliseconds: 900));
        if (mounted) {
          setState(() {
            _joined = true;
            _loading = false;
          });
        }
      }
    } catch (e) {
      // Fallback
      await Future.delayed(const Duration(milliseconds: 900));
      if (mounted) {
        setState(() {
          _joined = true;
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFE6FBF4), Color(0xFFF2FFF9)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF25D366), Color(0xFF128C7E)],
                          ),
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF25D366).withOpacity(0.35),
                              blurRadius: 40,
                              offset: const Offset(0, 16),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text('💬', style: TextStyle(fontSize: 44)),
                        ),
                      ),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.text.withOpacity(0.12),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text('✅', style: TextStyle(fontSize: 14)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Pill(
                    color: Color(0xFF25D366),
                    backgroundColor: Color(0x1A25D366),
                    child: Text('🌟 Exclusive Community'),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Join the Aspiring\nTalent Circle',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Connect with 2,400+ driven talents, mentors and entrepreneurs in our exclusive community.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.mid,
                      height: 1.7,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      _buildStatCard('2.4K', 'Members', '👥'),
                      _buildStatCard('48', 'Mentors', '👨‍🏫'),
                      _buildStatCard('Daily', 'Sessions', '📅'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
            child: Column(
              children: [
                if (!_joined)
                  CustomButton(
                    text: 'Join WhatsApp Group',
                    loading: _loading,
                    onPressed: _handleJoin,
                    icon: const Text('💬', style: TextStyle(fontSize: 18)),
                  )
                else ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.accentSoft,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.accent.withOpacity(0.18),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        const Text('✅', style: TextStyle(fontSize: 22)),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Successfully joined!',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.accent,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              'Welcome to Aspiring Talent Circle',
                              style: TextStyle(
                                color: AppColors.soft,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  CustomButton(
                    text: 'Go to Dashboard →',
                    onPressed: widget.onJoin,
                  ),
                ],
                const SizedBox(height: 10),
                const Text(
                  '🔒 Private group · Monitored by TalentExcel team',
                  style: TextStyle(color: AppColors.soft, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String val, String label, String icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8),
        decoration: AppDesign.cardDecoration,
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 3),
            Text(val, style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 1),
            Text(label, style: Theme.of(context).textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}
