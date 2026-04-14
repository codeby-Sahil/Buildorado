import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/login/presentation/models/login_models.dart';
import 'package:buildorado/features/login/presentation/widgets/login_buttons.dart';
import 'package:flutter/material.dart';

class SignupStep extends StatelessWidget {
  const SignupStep({
    super.key,
    required this.roles,
    required this.selectedRole,
    required this.onRoleSelected,
    required this.onSendOtp,
  });

  final List<LoginRoleItem> roles;
  final int selectedRole;
  final ValueChanged<int> onRoleSelected;
  final VoidCallback onSendOtp;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: _GradientTitle(),
                ),
                const SizedBox(height: 12),
                const Center(
                  child: Text(
                    'Create your account',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: HomePalette.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                const Center(
                  child: Text(
                    'Join 50,000+ builders & buyers today',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: HomePalette.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'I am a...',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: HomePalette.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: List.generate(roles.length, (index) {
                    final role = roles[index];
                    final selected = index == selectedRole;
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: index == 0 ? 10 : 0),
                        child: _RoleCard(
                          item: role,
                          selected: selected,
                          onTap: () => onRoleSelected(index),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 18),
                const _FormField(icon: Icons.person_rounded, hint: 'Full name'),
                const SizedBox(height: 12),
                const _FormField(icon: Icons.call_rounded, hint: 'Mobile number (+91)'),
                const SizedBox(height: 12),
                const _FormField(icon: Icons.mail_rounded, hint: 'Email address'),
                const SizedBox(height: 12),
                const _FormField(
                  icon: Icons.lock_rounded,
                  hint: 'Create password',
                  obscureIcon: Icons.visibility_outlined,
                ),
                const SizedBox(height: 14),
                const Center(
                  child: Text(
                    'By continuing you agree to our Terms of Service & Privacy Policy',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                      color: HomePalette.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const _DividerRow(),
                const SizedBox(height: 14),
                const Row(
                  children: [
                    Expanded(child: _SocialButton(icon: Icons.g_mobiledata_rounded, label: 'Google')),
                    SizedBox(width: 10),
                    Expanded(child: _SocialButton(icon: Icons.apple_rounded, label: 'Apple')),
                  ],
                ),
                const SizedBox(height: 14),
                const Center(
                  child: Text(
                    'Already have an account? Log in',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: HomePalette.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
          child: LoginPrimaryButton(label: 'Send OTP >', onTap: onSendOtp),
        ),
      ],
    );
  }
}

class _GradientTitle extends StatelessWidget {
  const _GradientTitle();

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [HomePalette.primary, HomePalette.cyan],
      ).createShader(bounds),
      child: const Text(
        'Buildoro',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final LoginRoleItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFAF5FF) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? HomePalette.primary : const Color(0xFFE0D7FF),
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Icon(item.icon, size: 26, color: HomePalette.textPrimary),
            const SizedBox(height: 6),
            Text(
              item.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: HomePalette.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              item.subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: HomePalette.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.icon,
    required this.hint,
    this.obscureIcon,
  });

  final IconData icon;
  final String hint;
  final IconData? obscureIcon;

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: HomePalette.textMuted,
        ),
        prefixIcon: Icon(icon, size: 18, color: HomePalette.textMuted),
        suffixIcon: obscureIcon == null
            ? null
            : Icon(obscureIcon, size: 18, color: HomePalette.textMuted),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE0D7FF), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: HomePalette.primary, width: 1.5),
        ),
      ),
    );
  }
}

class _DividerRow extends StatelessWidget {
  const _DividerRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(color: Color(0xFFE0D7FF))),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            'or sign up with',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: HomePalette.textMuted,
            ),
          ),
        ),
        Expanded(child: Divider(color: Color(0xFFE0D7FF))),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE0D7FF), width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: HomePalette.textPrimary),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: HomePalette.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
