import 'dart:async';

import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:buildorado/features/login/presentation/widgets/login_buttons.dart';
import 'package:flutter/material.dart';

class OtpStep extends StatefulWidget {
  const OtpStep({
    super.key,
    required this.onVerify,
    required this.onChangeNumber,
  });

  final VoidCallback onVerify;
  final VoidCallback onChangeNumber;

  @override
  State<OtpStep> createState() => _OtpStepState();
}

class _OtpStepState extends State<OtpStep> {
  int _seconds = 28;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_seconds == 0) {
        timer.cancel();
        return;
      }
      setState(() => _seconds--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timerText = _seconds == 0 ? 'now' : '0:${_seconds.toString().padLeft(2, '0')}';

    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 30, 24, 0),
            child: Column(
              children: [
                Container(
                  height: 82,
                  width: 82,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    gradient: const LinearGradient(
                      colors: [HomePalette.primary, HomePalette.cyan],
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x477C3AED),
                        blurRadius: 24,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.phone_iphone_rounded, size: 38, color: Colors.white),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Verify your number',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: HomePalette.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'We sent a 4-digit OTP to',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: HomePalette.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  '+91 98765 43210',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: HomePalette.primary,
                  ),
                ),
                const SizedBox(height: 28),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _OtpBox(value: '8', filled: true),
                    SizedBox(width: 12),
                    _OtpBox(value: '4', filled: true),
                    SizedBox(width: 12),
                    _OtpBox(value: '_', active: true),
                    SizedBox(width: 12),
                    _OtpBox(value: '_'),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Didn't receive it? Resend in ",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: HomePalette.textSecondary,
                      ),
                    ),
                    Text(
                      timerText,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _seconds == 0 ? HomePalette.primary : HomePalette.textPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 26),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x147850FF),
                        blurRadius: 16,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _SecureIcon(),
                          SizedBox(width: 10),
                          Text(
                            'Secure & Private',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: HomePalette.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Your number is only used for verification. We never share it with third parties or send spam.',
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.6,
                          fontWeight: FontWeight.w500,
                          color: HomePalette.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
          child: Column(
            children: [
              LoginPrimaryButton(
                label: 'Verify & Enter Buildoro >',
                onTap: widget.onVerify,
              ),
              const SizedBox(height: 10),
              LoginGhostButton(
                label: '< Change number',
                onTap: widget.onChangeNumber,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _OtpBox extends StatelessWidget {
  const _OtpBox({
    required this.value,
    this.filled = false,
    this.active = false,
  });

  final String value;
  final bool filled;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58,
      height: 64,
      decoration: BoxDecoration(
        color: filled ? const Color(0xFFFAF5FF) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: filled
              ? HomePalette.primary
              : active
                  ? HomePalette.cyan
                  : const Color(0xFFE0D7FF),
          width: 2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x127850FF),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        value,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: filled ? HomePalette.primary : HomePalette.textPrimary,
        ),
      ),
    );
  }
}

class _SecureIcon extends StatelessWidget {
  const _SecureIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      width: 34,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: const LinearGradient(
          colors: [Color(0xFFDCFCE7), Color(0xFFBBF7D0)],
        ),
      ),
      child: const Icon(Icons.lock_rounded, size: 16, color: HomePalette.textPrimary),
    );
  }
}
