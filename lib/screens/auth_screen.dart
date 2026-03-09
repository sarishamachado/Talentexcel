import 'package:flutter/material.dart';
import '../design_system.dart';
import '../widgets/custom_button.dart';

class AuthScreen extends StatefulWidget {
  final Function(bool isMentor, bool isSignup) onSuccess;
  const AuthScreen({super.key, required this.onSuccess});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;
  String _selectedRole = 'student';
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  final List<Map<String, String>> _roles = [
    {
      'id': 'student',
      'label': 'Student',
      'icon': '🎓',
      'desc': 'Learning & growing',
    },
    {
      'id': 'entrepreneur',
      'label': 'Entrepreneur',
      'icon': '💼',
      'desc': 'Building ventures',
    },
    {
      'id': 'mentor',
      'label': 'Mentor',
      'icon': '👨‍🏫',
      'desc': 'Guiding others',
    },
    {
      'id': 'admin',
      'label': 'Admin',
      'icon': '🛡️',
      'desc': 'Managing platform',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF0F4FF), Color(0xFFFFFFFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 60),
              // Header
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.28),
                      blurRadius: 28,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(Icons.hexagon, color: Colors.white, size: 28),
              ),
              const SizedBox(height: 14),
              Text(
                _isLogin ? 'Welcome back' : 'Join TalentExcel',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: 4),
              Text(
                _isLogin
                    ? 'Sign in to your account'
                    : 'Create your free account today',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppColors.soft),
              ),
              const SizedBox(height: 32),

              // Tab Toggle
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.bg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    _buildTabButton('Log In', _isLogin, () {
                      setState(() => _isLogin = true);
                    }),
                    _buildTabButton('Sign Up', !_isLogin, () {
                      setState(() => _isLogin = false);
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Form Fields
              if (!_isLogin)
                _buildField(
                  'Full Name',
                  'e.g. Alex Johnson',
                  Icons.person_outline,
                  _nameController,
                ),
              const SizedBox(height: 13),
              _buildField(
                'Email Address',
                'you@example.com',
                Icons.email_outlined,
                _emailController,
              ),
              const SizedBox(height: 13),
              _buildField(
                'Password',
                'Min. 8 characters',
                Icons.lock_outline,
                _passController,
                isPassword: true,
              ),

              if (!_isLogin) ...[
                const SizedBox(height: 24),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'CHOOSE YOUR ROLE',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
                const SizedBox(height: 10),
                ..._roles.map((role) => _buildRoleCard(role)),
              ],

              if (_isLogin) ...[
                const SizedBox(height: 13),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Forgot password?',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 24),
              CustomButton(
                text: _isLogin ? 'Log In to Account →' : 'Create Account →',
                onPressed: () =>
                    widget.onSuccess(_selectedRole == 'mentor', !_isLogin),
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () => setState(() => _isLogin = !_isLogin),
                child: RichText(
                  text: TextSpan(
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: AppColors.soft),
                    children: [
                      TextSpan(
                        text: _isLogin ? 'New here? ' : 'Have an account? ',
                      ),
                      TextSpan(
                        text: _isLogin ? 'Create account' : 'Log in',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabButton(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: active ? AppColors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: AppColors.text.withOpacity(0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: active ? AppColors.primary : AppColors.soft,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    String label,
    String placeholder,
    IconData icon,
    TextEditingController controller, {
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelSmall),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: AppColors.text.withOpacity(0.05),
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            obscureText: isPassword,
            decoration: InputDecoration(
              icon: Icon(icon, color: AppColors.soft, size: 20),
              hintText: placeholder,
              hintStyle: const TextStyle(color: AppColors.soft, fontSize: 15),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRoleCard(Map<String, String> role) {
    final bool isSelected = _selectedRole == role['id'];
    return GestureDetector(
      onTap: () => setState(() => _selectedRole = role['id']!),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primarySoft : AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.09),
                    blurRadius: 3,
                    spreadRadius: 3,
                  ),
                ]
              : [
                  BoxShadow(
                    color: AppColors.text.withOpacity(0.05),
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withOpacity(0.09)
                    : AppColors.bg,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Center(
                child: Text(
                  role['icon']!,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    role['label']!,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: AppColors.text,
                    ),
                  ),
                  Text(
                    role['desc']!,
                    style: const TextStyle(fontSize: 12, color: AppColors.soft),
                  ),
                ],
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                  width: 2,
                ),
                color: isSelected ? AppColors.primary : Colors.transparent,
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
