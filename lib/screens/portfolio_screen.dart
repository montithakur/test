import 'package:flutter/material.dart';
import '../models/portfolio_item.dart';
import '../widgets/section_title.dart';
import '../widgets/portfolio_card.dart';
import '../theme/app_theme.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  String _selectedCategory = 'All';

  static const List<String> _categories = [
    'All',
    'Branding',
    'Web Design',
    'Illustration',
    'Packaging',
    'UI/UX',
    'Print',
  ];

  static const List<PortfolioItem> _allItems = [
    PortfolioItem(
      title: 'Luxe Coffee Rebrand',
      category: 'Branding',
      description: 'Complete brand identity redesign for a premium coffee chain.',
      imageUrl: '',
    ),
    PortfolioItem(
      title: 'TechFlow SaaS Platform',
      category: 'Web Design',
      description: 'Modern web design for a B2B SaaS analytics platform.',
      imageUrl: '',
    ),
    PortfolioItem(
      title: 'Nature\'s Palette Collection',
      category: 'Illustration',
      description: 'A series of botanical illustrations for a lifestyle magazine.',
      imageUrl: '',
    ),
    PortfolioItem(
      title: 'Artisan Soap Co. Packaging',
      category: 'Packaging',
      description: 'Eco-friendly packaging design for an artisan soap brand.',
      imageUrl: '',
    ),
    PortfolioItem(
      title: 'FitTrack Mobile App',
      category: 'UI/UX',
      description: 'UI/UX design for a fitness tracking mobile application.',
      imageUrl: '',
    ),
    PortfolioItem(
      title: 'Jazz Festival Poster Series',
      category: 'Print',
      description: 'Series of vibrant concert posters for an annual jazz festival.',
      imageUrl: '',
    ),
    PortfolioItem(
      title: 'Bloom Florist Identity',
      category: 'Branding',
      description: 'Elegant brand identity for a luxury floral boutique.',
      imageUrl: '',
    ),
    PortfolioItem(
      title: 'EduLearn Platform',
      category: 'Web Design',
      description: 'Interactive e-learning platform design with gamification elements.',
      imageUrl: '',
    ),
    PortfolioItem(
      title: 'Urban Sketches Series',
      category: 'Illustration',
      description: 'Hand-drawn urban landscape illustrations for a travel guide.',
      imageUrl: '',
    ),
    PortfolioItem(
      title: 'Gourmet Chocolate Box',
      category: 'Packaging',
      description: 'Premium packaging design for a luxury chocolate brand.',
      imageUrl: '',
    ),
    PortfolioItem(
      title: 'MediCare Health App',
      category: 'UI/UX',
      description: 'Intuitive health management app design for elderly users.',
      imageUrl: '',
    ),
    PortfolioItem(
      title: 'Art Exhibition Catalog',
      category: 'Print',
      description: 'Elegant exhibition catalog design for a contemporary art gallery.',
      imageUrl: '',
    ),
  ];

  List<PortfolioItem> get _filteredItems {
    if (_selectedCategory == 'All') return _allItems;
    return _allItems
        .where((item) => item.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 16),
          const SectionTitle(
            title: 'Our Portfolio',
            subtitle:
                'Explore our diverse collection of creative work\nacross various industries and design disciplines.',
          ),
          const SizedBox(height: 32),
          _buildCategoryFilter(),
          const SizedBox(height: 24),
          _buildPortfolioGrid(),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _categories.map((category) {
          final isSelected = _selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedCategory = category;
                });
              },
              backgroundColor: AppTheme.lightBg,
              selectedColor: AppTheme.accentColor,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppTheme.darkText,
                fontWeight: FontWeight.w500,
              ),
              checkmarkColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPortfolioGrid() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _filteredItems.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return PortfolioCard(
          item: _filteredItems[index],
          onTap: () => _showProjectDetail(_filteredItems[index]),
        );
      },
    );
  }

  void _showProjectDetail(PortfolioItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          maxChildSize: 0.9,
          minChildSize: 0.4,
          expand: false,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppTheme.accentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        item.category,
                        style: const TextStyle(
                          color: AppTheme.accentColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      item.title,
                      style:
                          Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      item.description,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Project Details',
                      style:
                          Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    _buildDetailRow('Client', 'Confidential'),
                    _buildDetailRow('Duration', '4-6 Weeks'),
                    _buildDetailRow('Tools', 'Adobe Suite, Figma'),
                    _buildDetailRow('Year', '2024'),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.lightText,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.darkText,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
