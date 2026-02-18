import 'package:flutter/material.dart';
import '../models/service_model.dart';
import '../widgets/section_title.dart';
import '../widgets/service_card.dart';
import '../theme/app_theme.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  static const List<ServiceModel> _services = [
    ServiceModel(
      title: 'Brand Identity',
      description:
          'Complete branding solutions including logo design, brand guidelines, color palettes, and typography systems.',
      icon: Icons.palette,
    ),
    ServiceModel(
      title: 'Web Design',
      description:
          'Beautiful, responsive website designs that engage visitors and drive conversions with modern UI/UX principles.',
      icon: Icons.web,
    ),
    ServiceModel(
      title: 'Illustration',
      description:
          'Custom illustrations for editorial, advertising, packaging, and digital platforms in various artistic styles.',
      icon: Icons.brush,
    ),
    ServiceModel(
      title: 'UI/UX Design',
      description:
          'User-centered interface designs for mobile apps and web applications with intuitive navigation and workflows.',
      icon: Icons.phone_android,
    ),
    ServiceModel(
      title: 'Print Design',
      description:
          'Professional print materials including brochures, business cards, posters, flyers, and marketing collateral.',
      icon: Icons.print,
    ),
    ServiceModel(
      title: 'Packaging Design',
      description:
          'Eye-catching product packaging that stands out on shelves and communicates your brand story effectively.',
      icon: Icons.inventory_2,
    ),
    ServiceModel(
      title: 'Motion Graphics',
      description:
          'Animated graphics and videos for social media, presentations, advertisements, and brand storytelling.',
      icon: Icons.movie_creation,
    ),
    ServiceModel(
      title: 'Social Media Design',
      description:
          'Consistent, engaging social media graphics and templates that strengthen your online brand presence.',
      icon: Icons.share,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 16),
          const SectionTitle(
            title: 'Our Services',
            subtitle:
                'We offer a comprehensive range of graphic design services\nto help your brand make a lasting impression.',
          ),
          const SizedBox(height: 40),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _services.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              return ServiceCard(service: _services[index]);
            },
          ),
          const SizedBox(height: 40),
          _buildProcessSection(context),
        ],
      ),
    );
  }

  Widget _buildProcessSection(BuildContext context) {
    return Column(
      children: [
        const SectionTitle(
          title: 'Our Process',
          subtitle: 'A proven approach that delivers results every time.',
        ),
        const SizedBox(height: 32),
        _buildProcessStep('01', 'Discovery', 'We learn about your brand, goals, and target audience.'),
        const SizedBox(height: 16),
        _buildProcessStep('02', 'Concept', 'We develop creative concepts and present initial ideas.'),
        const SizedBox(height: 16),
        _buildProcessStep('03', 'Design', 'We refine the chosen direction into polished designs.'),
        const SizedBox(height: 16),
        _buildProcessStep('04', 'Deliver', 'We deliver final files and provide ongoing support.'),
      ],
    );
  }

  Widget _buildProcessStep(String number, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppTheme.accentColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.darkText,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.lightText,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
