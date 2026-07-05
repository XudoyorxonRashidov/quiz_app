import 'package:flutter/material.dart';
import '../models/subject.dart';
import '../theme/app_theme.dart';
import '../widgets/subject_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 20),
              _buildStatsCard(),
              const SizedBox(height: 24),
              const Text('Tayyormisiz?', style: AppTextStyles.sectionTitle),
              const SizedBox(height: 16),
              _buildSubjectGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {
            // TODO: chap tarafdagi menyuni ochish (Profil ekraniga o'tish)
          },
          icon: const Icon(Icons.menu, color: AppColors.textDark, size: 28),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Salom, Mehmon', style: AppTextStyles.greeting),
              SizedBox(height: 2),
              Text(
                'Qani unda testni ishlashni boshlang',
                style: AppTextStyles.subGreeting,
              ),
            ],
          ),
        ),
        const CircleAvatar(
          radius: 26,
          backgroundColor: Color(0xFFDDDDDD),
          // Haqiqiy profil rasmi tayyor bo'lganda shu joyga:
          // backgroundImage: AssetImage('assets/images/avatar.png'),
          child: Icon(Icons.person, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildStatsCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _StatItem(
              emoji: '🏆',
              label: 'Ranking',
              value: '358',
            ),
          ),
          Container(width: 1, height: 40, color: AppColors.background),
          Expanded(
            child: _StatItem(
              emoji: '🪙',
              label: 'Points',
              value: '358',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: subjects.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        final subject = subjects[index];
        return SubjectCard(
          subject: subject,
          onTap: () {
            // TODO: subject_screen.dart ga shu subject bilan navigatsiya qilish
          },
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  final String emoji;
  final String label;
  final String value;

  const _StatItem({
    required this.emoji,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(emoji, style: const TextStyle(fontSize: 26)),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: AppTextStyles.statLabel),
            Text(value, style: AppTextStyles.statValue),
          ],
        ),
      ],
    );
  }
}
