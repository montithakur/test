import 'package:flutter/material.dart';
import '../models/team_member.dart';
import '../widgets/section_title.dart';
import '../widgets/team_card.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const List<TeamMember> _teamMembers = [
    TeamMember(
      name: 'Alex Rivera',
      role: 'Creative Director',
      bio: 'With 12+ years in the industry, Alex leads the creative vision and ensures every project exceeds expectations.',
      imageUrl: '',
    ),
    TeamMember(
      name: 'Sarah Chen',
      role: 'Lead Designer',
      bio: 'Sarah specializes in brand identity and UI/UX, bringing a meticulous eye for detail to every project.',
      imageUrl: '',
    ),
    TeamMember(
      name: 'Marcus Johnson',
      role: 'Senior Illustrator',
      bio: 'Marcus creates captivating illustrations that tell stories and bring brands to life with vibrant artistry.',
      imageUrl: '',
    ),
    TeamMember(
      name: 'Emma Williams',
      role: 'Motion Designer',
      bio: 'Emma crafts dynamic motion graphics and animations that engage audiences across digital platforms.',
      imageUrl: '',
    ),
    TeamMember(
      name: 'David Kim',
      role: 'Web Designer',
      bio: 'David designs beautiful, responsive websites that combine aesthetics with seamless user experiences.',
      imageUrl: '',
    ),
    TeamMember(
      name: 'Lisa Patel',
      role: 'Print Specialist',
      bio: 'Lisa brings expertise in print production, ensuring every physical design piece is flawlessly executed.',
      imageUrl: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 16),
          _buildStorySection(context),
          const SizedBox(height: 48),
          _buildMissionSection(context),
          const SizedBox(height: 48),
          _buildTeamSection(context),
          const SizedBox(height: 48),
          _buildValuesSection(context),
        ],
      ),
    );
  }

  Widget _buildStorySection(BuildContext context) {
    return Column(
      children: [
        const SectionTitle(
          title: 'About Us',
          subtitle: 'Crafting visual stories since 2016',
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.lightBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'PixelCraft Design Studio was founded with a simple mission: to help businesses communicate their stories through exceptional design. What started as a small team of passionate creatives has grown into a full-service graphic design agency serving clients worldwide.\n\nWe believe that great design is more than just aesthetics — it\'s about solving problems, communicating ideas, and creating meaningful connections between brands and their audiences.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ],
    );
  }

  Widget _buildMissionSection(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const Icon(Icons.flag, color: AppTheme.accentColor, size: 32),
                const SizedBox(height: 12),
                const Text(
                  'Our Mission',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'To deliver innovative design solutions that elevate brands and inspire audiences.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.accentColor, Color(0xFFC0392B)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const Icon(Icons.visibility, color: Colors.white, size: 32),
                const SizedBox(height: 12),
                const Text(
                  'Our Vision',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'To be the most trusted creative partner for businesses seeking design excellence.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTeamSection(BuildContext context) {
    return Column(
      children: [
        const SectionTitle(
          title: 'Meet Our Team',
          subtitle: 'The creative minds behind your favorite designs.',
        ),
        const SizedBox(height: 32),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.72,
          ),
          itemCount: _teamMembers.length,
          itemBuilder: (context, index) {
            return TeamCard(member: _teamMembers[index]);
          },
        ),
      ],
    );
  }

  Widget _buildValuesSection(BuildContext context) {
    return Column(
      children: [
        const SectionTitle(
          title: 'Our Values',
          subtitle: 'The principles that guide everything we do.',
        ),
        const SizedBox(height: 24),
        _buildValueItem(
          Icons.lightbulb,
          'Innovation',
          'We constantly explore new techniques and trends to keep our work fresh and cutting-edge.',
        ),
        const SizedBox(height: 16),
        _buildValueItem(
          Icons.verified,
          'Quality',
          'We hold ourselves to the highest standards, ensuring every pixel is perfect.',
        ),
        const SizedBox(height: 16),
        _buildValueItem(
          Icons.people,
          'Collaboration',
          'We work as true partners with our clients, valuing their input at every stage.',
        ),
        const SizedBox(height: 16),
        _buildValueItem(
          Icons.eco,
          'Sustainability',
          'We prioritize eco-conscious design practices and sustainable materials.',
        ),
      ],
    );
  }

  Widget _buildValueItem(IconData icon, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.goldColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppTheme.goldColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.darkText,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppTheme.lightText,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
