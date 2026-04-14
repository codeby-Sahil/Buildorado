import 'package:buildorado/features/home/presentation/home_palette.dart';
import 'package:flutter/material.dart';

class PropertyAgentCard extends StatelessWidget {
  const PropertyAgentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x147850FF),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [HomePalette.primary, HomePalette.cyan],
              ),
            ),
            alignment: Alignment.center,
            child: const Text(
              'AK',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Arjun Kulkarni',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: HomePalette.textPrimary,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Senior Builder | Buildoro Verified',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: HomePalette.textSecondary,
                  ),
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    _AgentStat(label: '98% Response'),
                    SizedBox(width: 10),
                    _AgentStat(label: '4.9 Rating'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Row(
            children: [
              _ActionButton(
                icon: Icons.call_rounded,
                colors: [Color(0xFF059669), HomePalette.green],
              ),
              SizedBox(width: 8),
              _ActionButton(
                icon: Icons.chat_bubble_rounded,
                colors: [HomePalette.primary, Color(0xFFA855F7)],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AgentStat extends StatelessWidget {
  const _AgentStat({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: HomePalette.lilac,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: HomePalette.primary,
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.colors,
  });

  final IconData icon;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      width: 38,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(colors: colors),
      ),
      child: Icon(icon, size: 18, color: Colors.white),
    );
  }
}
